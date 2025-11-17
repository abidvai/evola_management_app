from django.db.models import Sum, Avg
from rest_framework import serializers

from service.models import Review, Service

from user.serializers import UserSerializer
from service.serializers import (
    ServiceSerializer, ReviewSerializer,
    AdditionalSerializer, BenefitSerializer
)

from .models import Category, Subscriber, PrivacyPolicy, Content

from core.utils import image_dimension_is_valid


class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
        fields = ("id", "title", "slug", "logo", )

    def validate_logo(self, value):
        size_in_mb = 1
        size = 1024 * 1024 * size_in_mb

        if value.size > size:
            raise serializers.ValidationError(f"Logo must not exceed {size_in_mb} MB")

        width, height = (512, 512)

        if not image_dimension_is_valid(value, width, height):
            raise serializers.ValidationError(f"Logo must not exceed dimension {width}X{height}")

        return value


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


class SellerDetailsSerializer(UserSerializer):
    def to_representation(self, instance):
        response = super().to_representation(instance)
        reviews = Review.objects.filter(service__seller=instance)
        rating = reviews.aggregate(Avg("rating"))
        average = rating["rating__avg"] if rating["rating__avg"] else 0
        services = instance.services.all()
        response.update({
            "average_rating": f"{average:.1f}",
            "reviews_count": reviews.count(),
            "reviews": ReviewSerializer(reviews[:6], many=True).data,
            "services": ServiceSerializer(services, many=True).data,
            "occupation": None,
            "work_details": None
        })

        try:
            occupation = instance.occupation
            work_detail = instance.work_detail
            response['occupation'] = {"name": occupation.name, "description": occupation.description}
            response['work_details'] = {"category": work_detail.category.title}
        except Exception:
            ...

        return response


class BoostedServiceSerializer(serializers.ModelSerializer):
    portfolio_photos = serializers.ListField(
        child=serializers.ImageField(),
        allow_null=False,
        write_only=True
    )

    is_boosted = serializers.SerializerMethodField()
    boost_priority = serializers.IntegerField(read_only=True)
    boost_expires = serializers.DateTimeField(read_only=True)

    class Meta:
        model = Service
        fields = (
            "id",
            "seller",
            "category",
            "title",
            "description",
            "location",
            "place_id",
            "latitude",
            "longitude",
            "time_from",
            "time_to",
            "cover_photo",
            "overview_video",
            "price",
            "status",
            "service_type",
            "portfolio_photos",
            "created_at",
            "updated_at",

            # BOOST FIELDS
            "is_boosted",
            "boost_priority",
            "boost_expires",
        )
        read_only_fields = ("id", "seller")

    def get_is_boosted(self, obj):
        return obj.boost_priority is not None
