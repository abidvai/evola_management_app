from django.conf import settings

from rest_framework import serializers
from rest_framework.exceptions import PermissionDenied

from .models import Plan, BoostedService, OrderedPlan

from core.paypal import PaypalClient

class PlanSerializer(serializers.ModelSerializer):
    class Meta:
        model = Plan
        fields = "__all__"


class BoostedServiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = BoostedService
        fields = "__all__"

    def validate(self, attrs):
        user = self.context.get("request").user
        service = attrs.get("service")

        if service.seller.pk != user.pk:
            raise PermissionDenied(detail="You are not the owner of this service")

        return attrs


class BoostingCheckoutSerializer(BoostedServiceSerializer):
    def create(self, validated_data):
        user = self.context.get("request").user
        paypal = PaypalClient(
            settings.PAYPAL_CLIENT_ID,
            settings.PAYPAL_CLIENT_SECRET
        )
        order_id, checkout_url = paypal.create_order(
            total_amount=validated_data['plan'].price,
            success_url=settings.PAYPAL_SUCCESS_URL_BOOSTING,
            cancel_url=settings.PAYPAL_CANCEL_URL_BOOSTING
        )

        if not checkout_url or not order_id:
            return serializers.ValidationError({"message": "Can't process payment. Something went wrong"})

        order, _ = OrderedPlan.objects.update_or_create(
            user=user,
            plan=validated_data['plan'],
            service=validated_data['service'],
            defaults={
                "order_id": order_id
            }
        )

        return checkout_url

    def save(self, **kwargs):
        return self.create(self.validated_data)
