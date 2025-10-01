from rest_framework import serializers

from .models import Conversation, Message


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

        if not  users_are_members:
            raise serializers.ValidationError({"message": "Either sender or receiver does not belong to the conversation inbox"})

        return attrs

