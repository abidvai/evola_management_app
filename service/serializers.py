import json
import os

from PIL import Image

from django.db import transaction

from rest_framework import serializers

from .models import (
    Service,
    Gallery,
    Additional,
    Benefit,
    Review,
    SaveList,
    Saved,
    Offer
)


class GallerySerializer(serializers.ModelSerializer):
    class Meta:
        model = Gallery
        fields = ("id", "image", )

    def validate_image(self, value):
        max_size_mb = 5
        max_size_bytes = max_size_mb * 1024 * 1024  # 5 MB in bytes

        if value.size > max_size_bytes:
            raise serializers.ValidationError({"message": f"Image size must be less than or equal to {max_size_mb}"})

        return value
    
    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['image'] = instance.get_image()
        return response


class ServiceSerializer(serializers.ModelSerializer):
    portfolio_photos = serializers.ListField(child=serializers.ImageField(), allow_null=False, write_only=True)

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
        )
        read_only_fields = ("id", "seller", )

    def validate_portfolio_photos(self, value):
        max_size_mb = 10
        max_size_bytes = max_size_mb * 1024 * 1024  # 10 MB in bytes

        if not value and not isinstance(value, list):
            raise serializers.ValidationError({"portfolio_photos": "Please upload at least one gallery photo"})
        
        for photo in value:
            if photo.size > max_size_bytes:
                raise serializers.ValidationError(f"Image size must be less than or equal to {max_size_mb}")
            
            serializer = GallerySerializer(data={"image": photo})
            serializer.is_valid(raise_exception=True)

        return value
    
    def create(self, validated_data):
        portfolio_photos = validated_data.pop("portfolio_photos")
        request = self.context.get("request")
        user = request.user
        validated_data['seller'] = user
        service = super().create(validated_data)
        
        for photo in portfolio_photos:
            Gallery.objects.create(service=service, image=photo)

        return service
    
    def to_representation(self, instance):
        request = self.context.get("request", None)
        response = super().to_representation(instance)
        category = instance.category
        seller = instance.seller
        response.update({
            "seller": {"id": seller.id, "full_name": seller.full_name, "photo": seller.get_photo()},
            "category": {"id": category.id, "title": category.title, "slug": category.slug},
            "overview_video": instance.video_url,
            "portfolio_photos": GallerySerializer(instance.gallery.all(), many=True).data,
            "average_rating": instance.average_rating,
            "cover_photo": instance.get_cover_photo(),
            "saved_as_favourite": False
        })
        if request:
            user = request.user
            if request.user.is_authenticated:
                response['saved_as_favourite'] = Saved.objects.filter(listing__user=user, service=instance).exists()

        return response
        

class AdditionalSerializer(serializers.ModelSerializer):
    class Meta:
        model = Additional
        fields = (
            "id",
            "service",
            "title",
            "description",
            "image",
            "price",
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['image'] = instance.get_image()
        return response


class BenefitSerializer(serializers.ModelSerializer):
    class Meta:
        model = Benefit
        fields = (
            "id",
            "service",
            "title",
            "description",
        )


class ReviewSerializer(serializers.ModelSerializer):
    class Meta:
        model = Review
        fields = (
            "user",
            "service",
            "text",
            "rating",
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        user = instance.user
        response['user'] = {"full_name": user.full_name, "role": user.role, "photo": user.get_photo()}
        return response


class SaveListSerializer(serializers.ModelSerializer):
    class Meta:
        model = SaveList
        fields = "__all__"
        read_only_fields = ("id", "user", )

    def create(self, validated_data):
        request = self.context.get("request")
        validated_data['user'] = request.user
        return super().create(validated_data)

    def to_representation(self, instance):
        response = super().to_representation(instance)
        services = [ {
            "id": item.service.id,
            "title": item.service.title,
            "price": item.service.price,
            "cover_photo": item.service.get_cover_photo(),
            "seller": {
                "full_name": item.service.seller.full_name,
                "photo": item.service.seller.get_photo()
            },
        } for item in instance.get_saved_items()]
        response['services'] = services
        return response


class SavedServiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = Saved
        fields = (
            "id",
            "listing",
            "service",
            "created_at"
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        service = instance.service
        response['service'] = {
            "id": service.id,
            "title": service.title,
            "price": service.price,
            "cover_photo": service.get_cover_photo(),
            "seller": {
                "full_name": service.seller.full_name,
                "photo": service.seller.get_photo()
            },
        }
        listing = instance.listing
        response['listing'] = {"id": listing.id, "title": listing.title}
        response['average_rating'] = instance.service.average_rating
        return response


class AddToFavouriteSerializer(serializers.Serializer):
    list_title = serializers.CharField()
    service_id = serializers.IntegerField()

    def validate(self, attrs):
        try:
            Service.objects.get(id=attrs.get("service_id"))
        except Service.DoesNotExist:
            raise serializers.ValidationError({"service_id": "No such service found with the provided ID"})
        return attrs


class CreateGallerySerializer(serializers.ModelSerializer):
    class Meta:
        model = Gallery
        fields = ("id", "image", )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['image'] = instance.get_image()
        return response


class CreateAdditionalSerializer(serializers.ModelSerializer):
    class Meta:
        model = Additional
        fields = (
            "id",
            "title",
            "description",
            "image",
            "price",
        )


class CreateBenefitSerializer(serializers.ModelSerializer):
    class Meta:
        model = Benefit
        fields = (
            "id",
            "title",
            "description",
        )


class CreateServiceSerializer(serializers.ModelSerializer):
    portfolio_photos = serializers.ListField(
        child=serializers.ImageField(),
        required=True,
        write_only=True
    )
    additionals = serializers.ListField(
        child=serializers.DictField(),
        required=False,
        write_only=True
    )
    benefits = serializers.ListField(
        child=serializers.DictField(),
        required=False,
        write_only=True
    )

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
            "service_type",
            "portfolio_photos",
            "additionals",
            "benefits",
            "created_at",
            "updated_at",
        )
        read_only_fields = ("id", "seller", )

    def validate_portfolio_photos(self, value):
        allowed_extensions = ['.jpg', '.jpeg', '.png', '.webp']

        for file in value:
            ext = os.path.splitext(file.name)[1].lower()
            
            if ext not in allowed_extensions:
                raise serializers.ValidationError("Only JPG, PNG, and WEBP images are allowed.")

            try:
                file.seek(0)
                Image.open(file).verify()
                file.seek(0)
            except Exception:
                raise serializers.ValidationError("Please choose only image files for portfolio photos")
        return value

    def validate(self, attrs):
        return attrs

    def create(self, validated_data):
        context = self.context
        request = context.get("request")
        user = request.user

        try:
            portfolio_photos = validated_data.pop("portfolio_photos", [])
            additionals = validated_data.pop("additionals", [])
            benefits = validated_data.pop("benefits", [])
        except Exception:
            ...

        with transaction.atomic():
            try:
                service = Service.objects.create(
                    seller=user,
                    **validated_data
                )
            except Exception as e:
                print(str(e))

            for data in portfolio_photos:
                serializer = CreateGallerySerializer(data={"image": data})
                serializer.is_valid(raise_exception=True)
                Gallery.objects.create(service=service, image=data)

            for data in additionals:
                additional_serializer = CreateAdditionalSerializer(data=data)
                additional_serializer.is_valid(raise_exception=True)
                Additional.objects.create(service=service, **data)

            for data in benefits:
                benefit_serializer = CreateBenefitSerializer(data=data)
                benefit_serializer.is_valid(raise_exception=True)
                Benefit.objects.create(service=service, **data)

        return service
    
    def to_representation(self, instance):
        response = super().to_representation(instance)
        response["portfolio_photos"] = GallerySerializer(instance.gallery.all(), many=True).data
        response["additionals"] = AdditionalSerializer(instance.additionals.all(), many=True).data
        response["benefits"] = BenefitSerializer(instance.benefits.all(), many=True).data
        return response


class CreateServiceSerializerFlutter(serializers.ModelSerializer):
    portfolio_photos = serializers.ListField(
        child=serializers.ImageField(),
        required=True,
        write_only=True
    )
    additionals = serializers.CharField(
        required=False,
        allow_null=True,
        write_only=True
    )
    benefits = serializers.CharField(
        required=False,
        allow_null=True,
        write_only=True
    )
    additionals_photos = serializers.ListField(
        child=serializers.ImageField(),
        allow_null=False,
        required=True,
        write_only=True
    )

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
            "service_type",
            "portfolio_photos",
            "additionals",
            "additionals_photos",
            "benefits",
            "created_at",
            "updated_at",
        )
        read_only_fields = ("id", "seller",)

    def validate_portfolio_photos(self, value):
        allowed_extensions = ['.jpg', '.jpeg', '.png', '.webp']

        for file in value:
            ext = os.path.splitext(file.name)[1].lower()

            if ext not in allowed_extensions:
                raise serializers.ValidationError("Only JPG, PNG, and WEBP images are allowed.")

            try:
                file.seek(0)
                Image.open(file).verify()
                file.seek(0)
            except Exception:
                raise serializers.ValidationError("Please choose only image files for portfolio photos")
        return value

    def validate_additionals_photos(self, value):
        allowed_extensions = ['.jpg', '.jpeg', '.png', '.webp']

        for file in value:
            ext = os.path.splitext(file.name)[1].lower()

            if ext not in allowed_extensions:
                raise serializers.ValidationError("Only JPG, PNG, and WEBP images are allowed.")

            try:
                file.seek(0)
                Image.open(file).verify()
                file.seek(0)
            except Exception:
                raise serializers.ValidationError("Please choose only image files for portfolio photos")
        return value

    def validate(self, attrs):
        parsed_additionals = attrs.get("additionals")
        additionals = json.loads(parsed_additionals)
        print("parsed additionals", additionals, type(additionals))
        additionals_photos = attrs.get("additionals_photos")

        if len(additionals_photos) != len(additionals):
            raise serializers.ValidationError({"additionals_photos": "Length of additionals and additionals_photos must be same"})

        return attrs

    def create(self, validated_data):
        context = self.context
        request = context.get("request")
        user = request.user
        try:
            portfolio_photos = validated_data.pop("portfolio_photos", [])
            additionals = json.loads(validated_data.pop("additionals"))
            additionals_photos = validated_data.pop("additionals_photos", [])
            benefits = json.loads(validated_data.pop("benefits"))

        except Exception as e:
            print("Error parsing %s" % str(e))

        with transaction.atomic():
            try:
                service = Service.objects.create(
                    seller=user,
                    **validated_data
                )
            except Exception as e:
                print(str(e))

            for data in portfolio_photos:
                serializer = CreateGallerySerializer(data={"image": data})
                serializer.is_valid(raise_exception=True)
                Gallery.objects.create(service=service, image=data)

            for idx, data in enumerate(additionals):
                data.update({"image": additionals_photos[idx]})
                additional_serializer = CreateAdditionalSerializer(data=data)
                additional_serializer.is_valid(raise_exception=True)
                Additional.objects.create(service=service, **data)

            for data in benefits:
                benefit_serializer = CreateBenefitSerializer(data=data)
                benefit_serializer.is_valid(raise_exception=True)
                Benefit.objects.create(service=service, **data)

        return service

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response["portfolio_photos"] = GallerySerializer(instance.gallery.all(), many=True).data
        response["additionals"] = AdditionalSerializer(instance.additionals.all(), many=True).data
        response["benefits"] = BenefitSerializer(instance.benefits.all(), many=True).data
        return response


class UpdateServiceSerializer(serializers.ModelSerializer):
    deleted_portfolio_photos_ids = serializers.ListField(
        child=serializers.IntegerField(),
        required=False,
        write_only=True
    )
    new_portfolio_photos = serializers.ListField(
        child=serializers.FileField(),
        required=False,
        write_only=True
    )
    additionals = serializers.ListField(
        child=serializers.DictField(),
        required=False,
        write_only=True
    )
    benefits = serializers.ListField(
        child=serializers.DictField(),
        required=False,
        write_only=True
    )
    cover_photo = serializers.ImageField(required=False, allow_null=True)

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
            "additionals",
            "benefits",
            "deleted_portfolio_photos_ids",
            "new_portfolio_photos",
            # "status",
            "created_at",
            "updated_at",
        )
        read_only_fields = ("id", "seller",)

    def validate_new_portfolio_photos(self, value):
        allowed_extensions = ['.jpg', '.jpeg', '.png', '.webp']

        for file in value:
            ext = os.path.splitext(file.name)[1].lower()

            if ext not in allowed_extensions:
                raise serializers.ValidationError("Only JPG, PNG, and WEBP images are allowed.")

            try:
                file.seek(0)
                Image.open(file).verify()
                file.seek(0)
            except Exception:
                raise serializers.ValidationError("Please choose only image files for portfolio photos")
        return value

    def validate_additionals(self, value):
        for a in value:
            try:
                Additional.objects.get(id=a.get("id"))
            except Exception as e:
                print(str(e))

        return value

    def validate_benefits(self, value):
        for a in value:
            try:
                Benefit.objects.get(id=a.get("id"))
            except Exception as e:
                print(str(e))

        return value

    # def validate_status(self, value):
    #     if value and value != "Suspended":
    #         raise serializers.ValidationError(f"You can't change status to %s" % str(value))
    #     return value

    def create(self, validated_data, *args, **kwargs):
        service = self.context.get("service")
        try:
            benefits = validated_data.pop("benefits", [])
            additionals = validated_data.pop("additionals", [])
            new_portfolio_photos = validated_data.pop("new_portfolio_photos", [])
            deleted_portfolio_photos_ids = validated_data.pop("deleted_portfolio_photos_ids", [])
        except Exception:
            ...

        Service.objects.update_or_create(
            id=service.id,
            defaults={
                **validated_data
            }
        )

        photos_to_delete = Gallery.objects.filter(id__in=deleted_portfolio_photos_ids)
        photos_to_delete.delete()

        for data in new_portfolio_photos:
            try:
                serializer = CreateGallerySerializer(data={"service": service.id, "image": data})
                serializer.is_valid(raise_exception=True)
                Gallery.objects.create(service=service, image=data)
            except Exception as e:
                print("Error creating gallery %s" % str(e))

        for data in additionals:
            try:
                additional = Additional.objects.get(id=data['id'])
                additional_serializer = CreateAdditionalSerializer(instance=additional, data=data, partial=True)
                additional_serializer.is_valid(raise_exception=True)
                additional_serializer.save()
            except Exception as e:
                print("Error updating additionals %s" % str(e))

        for data in benefits:
            try:
                benefit = Benefit.objects.get(id=data['id'])
                benefit_serializer = CreateBenefitSerializer(instance=benefit, data=data, partial=True)
                benefit_serializer.is_valid(raise_exception=True)
                benefit_serializer.save()
            except Exception as e:
                print("Error updating benefits %s" % str(e))

        return service

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response["portfolio_photos"] = GallerySerializer(instance.gallery.all(), many=True).data
        response["additionals"] = AdditionalSerializer(instance.additionals.all(), many=True).data
        response["benefits"] = BenefitSerializer(instance.benefits.all(), many=True).data
        return response


class OfferSerializer(serializers.ModelSerializer):
    class Meta:
        model = Offer
        fields = "__all__"

    def to_representation(self, instance):
        response = super().to_representation(instance)
        service = instance.service
        response['service'] = {
            "id": service.id, "title": service.title, "cover_photo": service.get_cover_photo(), "price": str(service.price)
        }
        return response

