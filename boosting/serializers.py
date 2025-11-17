from rest_framework import serializers

from .models import Plan, BoostedService


class PlanSerializer(serializers.ModelSerializer):
    class Meta:
        model = Plan
        fields = "__all__"


class BoostedServiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = BoostedService
        fields = "__all__"
