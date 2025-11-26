from django.conf import settings
from django.contrib.auth import get_user_model

from rest_framework import serializers

from order.models import Order
from order.serializers import OrderSerializer

from service.serializers import ServiceSerializer
from core.serializers import ServiceDetailsSerializer

from boosting.models import BoostedService
from .models import Occupation, WorkDetail, Certification


User = get_user_model()


class OccupationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Occupation
        fields = ("id", "user", "name", "description", )
        read_only_fields = ("id", "user", )

    def create(self, validated_data):
        request = self.context.get("request")
        user = request.user
        validated_data['user'] = user
        
        instance, _ = Occupation.objects.update_or_create(
            user=user,
            defaults={
                "name": validated_data['name'],
                "description": validated_data['description']
            }
        )

        return instance


class WorkDetailSerializer(serializers.ModelSerializer):
    class Meta:
        model = WorkDetail
        fields = ("id", "user", "category", "experience", )
        read_only_fields = ("id", "user", )

    def create(self, validated_data):
        request = self.context.get("request")
        user = request.user
        validated_data['user'] = user

        instance, _ = WorkDetail.objects.update_or_create(
            user=user,
            defaults={
                "category": validated_data['category'],
                "experience": validated_data['experience']
            }
        )

        return instance
        
    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['certifications'] = CertificationSerializer(instance.certifications.all(), many=True).data
        return response


class CertificationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Certification
        fields = ("id", "work", "attachment", )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['attachment'] = f"{settings.DOMAIN}{instance.attachment.url}"
        return response


class CompleteProfileSerializer(serializers.Serializer):
    USER_TYPES = ("Individual", "Company")

    photo = serializers.ImageField(required=False)
    cover_photo = serializers.ImageField(required=False)
    information = serializers.JSONField(required=False, allow_null=True)
    work_details = serializers.JSONField(required=False, allow_null=True)
    user_type = serializers.ChoiceField(choices=USER_TYPES, default="Individual")
    team_size = serializers.CharField(required=False, default="1")
    attachments = serializers.ListField(child=serializers.FileField(), required=False, allow_null=True)

    def validate(self, attrs):
        context = self.context
        request = context.get("request")
        self.user = User.objects.get(id=request.user.id)
        user_type = attrs.get("user_type")

        if user_type == "Company":
            team_size = attrs.get("team_size")
            self.user.is_individual = False
            self.user.team_size =team_size

        self.user.save()

        return attrs

    def create(self, validated_data):
        response = {
            "information": None,
            "work_details": None,
            "photo": None,
            "cover_photo": None
        }
        information_data = validated_data.get("information", None)
        work_details_data = validated_data.get("work_details", None)
        photo = validated_data.get("photo", None)
        cover_photo = validated_data.get("cover_photo", None)
        update_user = False

        if information_data:
            information = None
            i_serializer = OccupationSerializer(data=information_data, context=self.context)
            i_serializer.is_valid(raise_exception=True)
            information = i_serializer.save()
            response["information"] = OccupationSerializer(information).data
            
        if work_details_data:
            work_details = None
            w_serializer = WorkDetailSerializer(data=work_details_data, context=self.context)
            w_serializer.is_valid(raise_exception=True)
            work_details = w_serializer.save()
            attachments = validated_data.get("attachments", [])

            for attachment in attachments:
                print(attachment)
                certification_serializer = CertificationSerializer(data={"work": work_details.pk, "attachment": attachment})
                
                if certification_serializer.is_valid():
                    print("got attachment")
                    certification_serializer.save()
                else:
                    print(certification_serializer.errors)
            
            response["work_details"] = WorkDetailSerializer(work_details).data
            
        if photo:
            update_user = True
            self.user.photo = photo

        if cover_photo:
            update_user = True
            self.user.cover_photo = cover_photo
            print("saving cover photo")

        if update_user:
            self.user.save()
        
        response['photo'] = self.user.get_photo()
        response['cover_photo'] = self.user.get_cover_photo()

        return response
    
    def save(self, **kwargs):
        return self.create(self.validated_data)
    

class ReceivedOrderSerializer(OrderSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        user = instance.user
        response['user'] = {"full_name": user.full_name, "email_address": user.email_address, "photo": user.get_photo()}
        return response


class SellerServiceSerializer(ServiceSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['seller'] = instance.seller.id
        orders = Order.objects.filter(service__service=instance)
        service_complete_orders = orders.filter(status="Completed")
        response['completed_orders'] = service_complete_orders.count()
        response['active_orders'] = orders.filter(status="Active").count()
        response['is_boosted'] = BoostedService.objects.filter(service=instance, is_active=True).exists()
        return response


class SellerServiceDetailsSerializer(ServiceDetailsSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        try:
            keys_to_pop = ("seller", "average_rating", "saved_as_favourite", "reviews", )
            for key in keys_to_pop:
                response.pop(key)
        except Exception as e:
            ...
        return response
