from rest_framework import serializers

from .models import (
    Service,
    Gallery,
    Additional,
    Benefit,
    Review,
    Saved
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


class ServiceSerializer(serializers.ModelSerializer):
    gallery_photos = serializers.ListField(child=serializers.ImageField(), allow_null=False, write_only=True)

    class Meta:
        model = Service
        fields = (
            "id",
            "seller",
            "category",
            "title",
            "description",
            "location",
            "time_from",
            "time_to",
            "cover_photo",
            "overview_video",
            "price",
            "publish",
            "gallery_photos",
            "created_at",
            "updated_at",
        )
        read_only_fields = ("id", "seller", )

    def validate_gallery_photos(self, value):
        max_size_mb = 5
        max_size_bytes = max_size_mb * 1024 * 1024  # 5 MB in bytes

        if not value and not isinstance(value, list):
            raise serializers.ValidationError({"gallery_photos": "Please upload at least one gallery photo"})
        
        for photo in value:
            if photo.size > max_size_bytes:
                raise serializers.ValidationError(f"Image size must be less than or equal to {max_size_mb}")
            
            serializer = GallerySerializer(data={"image": photo})
            serializer.is_valid(raise_exception=True)

        return value
    
    def create(self, validated_data):
        gallery_photos = validated_data.pop("gallery_photos")
        request = self.context.get("request")
        user = request.user
        validated_data['seller'] = user
        service = super().create(validated_data)
        
        for photo in gallery_photos:
            Gallery.objects.create(service=service, image=photo)

        return service
    
    def to_representation(self, instance):
        response = super().to_representation(instance)
        category = instance.category
        seller = instance.seller
        response['seller'] = {"full_name": seller.full_name}
        response['category'] = {"title": category.title, "slug": category.slug}
        response['overview_video'] = instance.video_url
        response['gallery_photos'] = GallerySerializer(instance.gallery.all(), many=True).data
        response['average_rating'] = instance.average_rating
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
            "location",
            "text",
            "rating",
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        user = instance.user
        response['user'] = {"full_name": user.full_name, "role": user.role, "photo": user.get_photo()}
        return response


class SavedServiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = Saved
        fields = (
            "id",
            "user",
            "service",
            "created_at"
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        service = instance.service
        response['service'] = {"title": service.title, "price": service.price, "seller": service.seller.full_name}
        response['average_rating'] = instance.service.average_rating
        return response
