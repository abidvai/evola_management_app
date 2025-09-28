from django.contrib.auth import get_user_model

from rest_framework import serializers

User = get_user_model()


class UserSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True)
    password2 = serializers.CharField(write_only=True)
    user_id = serializers.IntegerField(source='id', read_only=True)

    class Meta:
        model = User
        fields = (
            "user_id", "full_name", "email_address", "phone_number", "password", "password2", "photo", "cover_photo",
            "is_active", "role", "is_individual", "team_size", "created_at",
        )

    def validate_password2(self, value):
        password = self.initial_data.get("password")

        if password and value and password != value:
            raise serializers.ValidationError("Passwords mismatched.")

        return value

    def create(self, validated_data):
        validated_data.pop("password2")
        user = User.objects.create(
            is_active=False,
            **validated_data
        )
        user.set_password(validated_data['password'])
        user.save()
        return user

    def to_representation(self, instance):
        response = super().to_representation(instance)
        response['photo'] = instance.get_photo()
        response['cover_photo'] = instance.get_cover_photo()
        return response


class ImageUploadSerializer(serializers.Serializer):
    photo = serializers.ImageField()
