from django.conf import settings

from rest_framework import serializers

from .models import Occupation, WorkDetail, Certification


class OccupationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Occupation
        fields = ("id", "user", "name", "description", )
        read_only_fields = ("id", "user", )

    def create(self, validated_data):
        request = self.context.get("request")
        user = request.user
        validated_data['user'] = user

        try:
            self.Meta.model.objects.get(user=user)
            raise serializers.ValidationError({"message": f"{self.Meta.model.__name__} already added"})
        except  self.Meta.model.DoesNotExist:
            return super().create(validated_data)


class WorkDetailSerializer(serializers.ModelSerializer):
    class Meta:
        model = WorkDetail
        fields = ("id", "user", "category", "experience", )
        read_only_fields = ("id", "user", )

    def create(self, validated_data):
        request = self.context.get("request")
        user = request.user
        validated_data['user'] = user

        try:
            self.Meta.model.objects.get(user=user)
            raise serializers.ValidationError({"message": f"{self.Meta.model.__name__} already added"})
        except  self.Meta.model.DoesNotExist:
            return super().create(validated_data)
        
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
