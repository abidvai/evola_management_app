from django.utils import timezone
from django.contrib.auth import get_user_model

from rest_framework import serializers

from .models import Conversation, Message
from service.models import Service, Offer, Additional

from service.serializers import OfferSerializer
from order.serializers import BookingSerializer, CustomBookingSerializer

class MediaSerializer(serializers.Serializer):
    media = serializers.ImageField()

    def validate(self, attrs):
        image = attrs['media']
        size_in_mb = 2
        max_size = 1024 * 1024 * size_in_mb
        if image.size > max_size:
            raise serializers.ValidationError({"message": f"Image file must not exceed {size_in_mb} mb"})
        return attrs

class TextSerializer(serializers.Serializer):
    text = serializers.CharField()


class ConversationSerializer(serializers.ModelSerializer):
    class Meta:
        model = Conversation
        fields = (
            "id",
            "conversation_id",
            "members",
            "currently_in_inbox"
        )

    def to_representation(self, instance):
        context = self.context
        request = context.get("request")
        user = request.user
        members = list(instance.members.all())  # force evaluation

        response = super().to_representation(instance)
        last_message = None
        messages = Message.objects.filter(conversation=instance).order_by('-id')

        if messages.exists():
            last_message = MessageSerializer(messages.first()).data

        # Safely determine chat_with user
        chat_with = None
        if len(members) == 2:
            user1, user2 = members
            chat_with = user1 if user.id == user2.id else user2
        elif len(members) == 1:
            # Conversation only has one member
            # You can skip or handle differently
            chat_with = members[0] if members[0].id != user.id else None
        else:
            chat_with = None

        response['chat_with'] = (
            {
                "id": chat_with.id,
                "full_name": chat_with.full_name,
                "photo": chat_with.get_photo(),
                "is_online": chat_with.is_online,
                "last_login": chat_with.last_login
            }
            if chat_with else None
        )
        response['last_message'] = last_message
        response.pop("members", None)

        return response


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
        sender = instance.sender
        receiver = instance.receiver
        response['sender'] = {
            "id": sender.id,
            "full_name": sender.full_name,
            "photo": sender.get_photo()
        }
        response['receiver'] = {
            "id": receiver.id,
            "full_name": receiver.full_name,
            "photo": receiver.get_photo()
        }
        if instance.offer:
            response['offer'] = OfferSerializer(instance.offer).data

        response['media'] = instance.get_media_url()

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

    def update_conversation_last_message_time(self, instance):
        conversation = instance.conversation
        conversation.last_message_at = timezone.now()
        conversation.save(update_fields=['last_message_at'])
        return conversation

    def validate(self, attrs):
        sender = attrs.get("sender")
        receiver = attrs.get("receiver")
        conversation = attrs.get("conversation")
        members = conversation.members.all()
        users_are_members = sender in members and receiver in members
        message_type = attrs.get("message_type")
        service = attrs.get("service")

        if message_type == "Offer":
            if not service:
                raise serializers.ValidationError({"message": "Service is required."})

            offer_data = self.initial_data.get("offer_data", {})
            offer_data.update({"service": service.id, "receiver": receiver.id})
            serializer = OfferSerializer(data=offer_data)
            serializer.is_valid(raise_exception=True)
            self.offer_serializer = serializer

            if not serializer.is_valid():
                raise serializers.ValidationError({"offer_data": serializer.errors})

        elif message_type == "Text":
            text = attrs.get("text")
            text_serializer = TextSerializer(data={"text": text})
            text_serializer.is_valid(raise_exception=True)

        elif message_type == "Media":
            media_serializer = MediaSerializer(data={"media": attrs.get("media")})
            media_serializer.is_valid(raise_exception=True)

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
            try:
                self.validated_data.pop("offer_data", None)
                self.validated_data.pop("service", None)
                instance = Message.objects.create(**self.validated_data)
                self.update_conversation_last_message_time(instance)
                return instance

            except Exception as e:
                print("Error in sending message", str(e))

        elif message_type == "Offer":
            try:
                offer = self.offer_serializer.save()
                self.validated_data['offer'] = offer
                instance =  Message.objects.create(**self.validated_data)
                self.update_conversation_last_message_time(instance)
                return instance

            except Exception as e:
                print("Error in sending message", str(e))

        elif message_type == "Media":
            try:
                self.validated_data.pop("offer_data", None)
                self.validated_data.pop("service", None)
                instance = Message.objects.create(**self.validated_data)
                self.update_conversation_last_message_time(instance)
                return instance

            except Exception as e:
                print("Error in sending message", str(e))

        return validated_data


class SendImageMessageSerializer(serializers.ModelSerializer):

    class Meta:
        model = Message
        fields = (
            "id",
            "conversation",
            "sender",
            "receiver",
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
        media_serializer = MediaSerializer(data={"media": attrs.get("media")})
        media_serializer.is_valid(raise_exception=True)

        if not users_are_members:
            raise serializers.ValidationError(
                {"message": "Either sender or receiver does not belong to the conversation inbox"})

        return attrs

    def create(self, validated_data):
        conversation = self.validated_data.get("conversation")

        if validated_data.get("receiver") in conversation.currently_in_inbox.all():
            print("receiver in inbox", validated_data.get("receiver"))
            validated_data['seen'] = True

        instance = Message.objects.create(**validated_data)

        conversation = instance.conversation
        conversation.last_message_at = timezone.now()
        conversation.save()

        return instance


class OfferStatusUpdateSerializer(serializers.Serializer):
    CHOICES = (
        "Pending",
        "Accepted",
        "Declined",
        "Withdrawn"
    )
    message_id = serializers.IntegerField()
    user = serializers.IntegerField()
    status = serializers.ChoiceField(choices=CHOICES)

    def validate(self, attrs):
        try:
            message = Message.objects.get(id=attrs.get("message_id"))
            offer = message.offer

            if not offer:
                raise serializers.ValidationError({"message": "The message does not contain any offer"})

        except Message.DoesNotExist:
            raise serializers.ValidationError({"conversation": "No such message with the provided message_id"})

        try:
            user = get_user_model().objects.get(id=attrs.get("user"))
            updates_status = attrs.get("status")

            if updates_status in ['Accepted', 'Declined']:
                if user.id != offer.receiver.id:
                    raise serializers.ValidationError({"user": "You are not the receiver of this offer"})

            elif updates_status in ['Withdrawn']:
                if user.id != offer.service.seller.id:
                    raise serializers.ValidationError({"user": "Only sender/seller can withdraw the offer"})

        except get_user_model().DoesNotExist:
            raise serializers.ValidationError({"user": "No such user"})

        return {
            "message": message,
            "offer": offer,
            "status": attrs.get("status"),
            "user": user
        }

    def create_booking_on_acceptance(self, offer):
        booking_data = {
            "service_id": offer.service.id,
            "additional_service_ids": Additional.objects.filter(service=offer.service).values_list("id", flat=True),
            "event_time": offer.event_time,
            "event_date": offer.event_date,
            "event_location": offer.location,
            "price": offer.price
        }
        serializer = CustomBookingSerializer(data=booking_data, context={"user": self.validated_data['user']})
        serializer.is_valid(raise_exception=True)
        order = serializer.save()
        order.status = "Accepted"
        order.offer = offer
        order.order_type = "Custom"
        order.description = offer.description
        order.save(update_fields=['status', 'offer', 'description', 'order_type', ])

    def save(self, **kwargs):
        message = self.validated_data['message']
        offer = self.validated_data['offer']
        offer.status = self.validated_data['status']
        offer.save(update_fields=['status'])

        if offer.status == "Accepted":
            self.create_booking_on_acceptance(offer=offer)

        return message
