from decimal import Decimal
from pickle import FRAME

from django.db.models import Sum
from django.contrib.auth import get_user_model
from django.utils.translation import gettext_lazy as _

from rest_framework import serializers
from rest_framework.exceptions import AuthenticationFailed
from rest_framework_simplejwt.serializers import TokenObtainPairSerializer

from core.models import Subscriber
from order.models import Order
from service.models import Service, Review
from order.serializers import OrderedAdditionalSerializer

from .tasks import send_bulk_emails


class AuthTokenSerializer(TokenObtainPairSerializer):
    @classmethod
    def get_token(cls, user):
        return super().get_token(user)

    # Override validate to return extra data in payload
    def validate(self, attrs):
        try:
            data = super().validate(attrs)
        except AuthenticationFailed:
            raise AuthenticationFailed(_("Invalid email or password. Please try again."))

        if not self.user.is_superuser:
            raise AuthenticationFailed(_("Invalid email or password. Please try again."))

        refresh = self.get_token(self.user)
        access_token = refresh.access_token

        exp_timestamp = access_token['exp']  # seconds
        exp_millis = int(exp_timestamp * 1000)

        return {
            "access_token": str(access_token),
            "refresh_token": str(refresh),
            "access_token_valid_till": exp_millis,
            "user_id": self.user.id,
            "role": self.user.role,
        }


class AdminUserSerializer(serializers.ModelSerializer):
    class Meta:
        model = get_user_model()
        fields = (
            "id", "full_name", "email_address", "phone_number", "photo", "cover_photo",
            "is_active", "role", "is_individual", "team_size", "created_at",
        )


class OrderSerializer(serializers.ModelSerializer):
    class Meta:
        model = Order
        fields = "__all__"

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['seller'] = instance.seller.full_name
        response['buyer'] = instance.user.full_name
        response['event_name'] = instance.service.service.title
        return response


class OrderDetailsSerializer(OrderSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        seller = instance.seller
        buyer = instance.user
        service = instance.service.service
        additionals = instance.additionals.all()
        response['seller'] = {
            "id": seller.id,
            "full_name": seller.full_name,
            "email_address": seller.email_address,
            "photo": seller.get_photo()
        }
        response['buyer'] = {
            "id": buyer.id,
            "full_name": buyer.full_name,
            "email_address": buyer.email_address,
            "photo": buyer.get_photo()
        }
        response['service'] = {
            "id": service.id,
            "title": service.title,
            "cover_photo": service.get_cover_photo(),
            "description": service.description
        }
        response['additionals'] = OrderedAdditionalSerializer(additionals, many=True).data
        return response


class ServiceRequestSerializer(serializers.ModelSerializer):
    class Meta:
        model = Service
        fields = "__all__"

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['seller'] = instance.seller.full_name
        response['category'] = instance.category.title
        return response


class SellerDetailsSerializer(AdminUserSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)

        orders = instance.received_orders.all()
        active_orders = orders.filter(status="Active")
        paid_orders = orders.filter(paid=True)
        complete_orders = orders.filter(status="Completed")
        earning = paid_orders.aggregate(Sum("amount"))

        services = instance.services.all()

        reviews = Review.objects.filter(service__seller=instance).only("id")

        response.update({
            "total_paid_orders": paid_orders.count(),
            "total_active_orders": active_orders.count(),
            "total_completed_orders": complete_orders.count(),
            "total_earning": earning['amount__sum'] if earning['amount__sum'] else Decimal(0.0),
            "total_reviews": reviews.count(),
            "active_orders": OrderSerializer(active_orders, many=True).data,
            "services": ServiceRequestSerializer(services, many=True).data
        })
        return response


class UserDetailsSerializer(AdminUserSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        orders = instance.orders.all()
        active_orders = orders.filter(status="Active")
        paid_orders = orders.filter(paid=True)
        pending_orders = orders.filter(status="Pending")
        total_bought = paid_orders.aggregate(Sum("amount"))

        reviews = Review.objects.filter(user=instance).only("id")

        response.update({
            "total_paid_orders": paid_orders.count(),
            "total_active_orders": active_orders.count(),
            "total_pending_orders": pending_orders.count(),
            "total_bought": total_bought['amount__sum'] if total_bought['amount__sum'] else Decimal(0.0),
            "total_reviews": reviews.count(),
            "active_orders": OrderSerializer(active_orders, many=True).data,
        })
        return response


class SendEmailToUsersSerializer(serializers.Serializer):
    USER_CHOICES = (
        ("All", "All"),
        ("Sellers", "Sellers"),
        ("Buyers", "Buyers"),
        ("Subscribers", "Subscribers")
    )

    target_audience = serializers.ChoiceField(choices=USER_CHOICES)
    subject = serializers.CharField()
    body = serializers.CharField()

    def get_receivers(self):
        receivers = []
        to = self.validated_data.get("target_audience")
        users = get_user_model().objects.filter(is_active=True, is_superuser=False)

        if to == "All":
            receivers = users

        elif to == "Sellers":
            receivers = users.filter(role="Seller")

        elif to == "Buyers":
            receivers = users.filter(role="Buyer")

        elif to == "Subscribers":
            receivers = Subscriber.objects.all()

        return receivers

    def save(self, **kwargs):
        emails = [ user.email_address for user in self.get_receivers()]

        send_bulk_emails.delay(
            self.validated_data.get("subject"),
            self.validated_data.get("body"),
            emails
        )
