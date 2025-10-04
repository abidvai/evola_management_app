from rest_framework import serializers

from service.models import Service, Offer
from .models import Conversation, Message

from service.serializers import OfferSerializer


class CoversationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Conversation
        fields = (
            "conversation_id",
            "members",
            "currently_in_inbox"
        )


class MessageSerializer(serializers.ModelSerializer):
    class Meta:
        model = Message
        fields = (
            "id",
            "conversation",
            "sender",
            "receiver",
            "text",
            "service",
            "offer",
            "media",
            "message_type",
            "seen",
            "created_at",
        )

    def validate_service(self, value):
        if value:
            if not Service.objects.filter(id=value).exists():
                raise serializers.ValidationError("No service found with the provided ID")
        return value

    def validate(self, attrs):
        sender = attrs.get("sender")
        receiver = attrs.get("receiver")
        conversation = attrs.get("conversation")
        members = conversation.members.all()
        users_are_members = sender in members and receiver in members

        if not  users_are_members:
            raise serializers.ValidationError({"message": "Either sender or receiver does not belong to the conversation inbox"})

        return attrs

    def to_representation(self, instance):
        response = super().to_representation(instance)
        if instance.offer:
            response['offer'] = OfferSerializer(instance.offer).data
        return response

class SendMessageSerializer(serializers.ModelSerializer):
    offer_data = serializers.JSONField(required=False, read_only=True)

    class Meta:
        model = Message
        fields = (
            "id",
            "conversation",
            "sender",
            "receiver",
            "text",
            "service",
            "offer_data",
            "media",
            "message_type",
            "seen",
            "created_at",
        )

    def validate(self, attrs):
        sender = attrs.get("sender")
        receiver = attrs.get("receiver")
        conversation = attrs.get("conversation")
        members = conversation.members.all()
        users_are_members = sender in members and receiver in members
        message_type = attrs.get("message_type")
        service = attrs.get("service")

        if message_type == "Offer" and service:
            offer_data = self.initial_data.get("offer_data", {})
            offer_data.update({"service": service.id, "receiver": receiver.id})
            serializer = OfferSerializer(data=offer_data)
            self.offer_serializer = serializer

            if not serializer.is_valid():
                raise serializers.ValidationError({"offer_data": serializer.errors})

        if not users_are_members:
            raise serializers.ValidationError(
                {"message": "Either sender or receiver does not belong to the conversation inbox"})

        return attrs

    def create(self, validated_data):
        message_type = self.validated_data.get("message_type")
        conversation = self.validated_data.get("conversation")

        if validated_data.get("receiver") in conversation.currently_in_inbox.all():
            self.validated_data['seen'] = True

        if message_type == "Text":
            self.validated_data.pop("offer_data", None)
            self.validated_data.pop("service", None)
            return Message.objects.create(**self.validated_data)

        elif message_type == "Offer":
            offer = self.offer_serializer.save()
            self.validated_data['offer'] = offer
            return Message.objects.create(**self.validated_data)
