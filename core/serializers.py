from rest_framework import serializers

from service.serializers import ServiceSerializer, ReviewSerializer, AdditionalSerializer, BenefitSerializer

from .models import Category, Subscriber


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
    