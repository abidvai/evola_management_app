from rest_framework import serializers

from service.serializers import ServiceSerializer, ReviewSerializer, AdditionalSerializer, BenefitSerializer

from .models import Category, Subscriber, PrivacyPolicy, Content


class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = ("id", "title", "slug", "logo", )


class ServiceDetailsSerializer(ServiceSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['additionals'] = AdditionalSerializer(instance.additionals.all(), many=True).data
        response['benefits'] = BenefitSerializer(instance.benefits.all(), many=True).data
        response['reviews'] = ReviewSerializer(instance.reviews.all(), many=True).data
        return response


class SubscriberSerializer(serializers.ModelSerializer):
    class Meta:
        model = Subscriber
        fields = ("email_address", "created_at", )


class CategoryWithServicesSerializer(serializers.ModelSerializer):
    category = serializers.CharField(source="title")
    services = ServiceSerializer(many=True)

    class Meta:
        model = Category
        fields = ("category", "services")


class ContentSerializer(serializers.ModelSerializer):
    class Meta:
        model = Content
        fields = "__all__"

    def validate_banner(self, value):
        size_in_mb = 5
        max_size = size_in_mb * 1024 * 1024
        print(max_size, value.size)
        if value.size > max_size:
            raise serializers.ValidationError(f"Banner size must not exceed %s mb" % str(size_in_mb))

        return value

    def validate_media(self, value):
        size_in_mb = 50
        max_size = size_in_mb * 1024 * 1024

        if value.size > max_size:
            raise serializers.ValidationError(f"Media size must not exceed %s mb" % str(size_in_mb))

        return value


class PrivacyPolicySerializer(serializers.ModelSerializer):
    class Meta:
        model = PrivacyPolicy
        fields = "__all__"
