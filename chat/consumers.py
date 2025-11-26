import json
from django.contrib.auth import get_user_model

from asgiref.sync import async_to_sync
from channels.generic.websocket import WebsocketConsumer

from .models import Conversation
from .utils import generate_conversation_id
from .serializers import (
    SendMessageSerializer,
    MessageSerializer,
    OfferStatusUpdateSerializer
)
from .tasks import connect_user_to_app, disconnect_user_from_app


User = get_user_model()


class SocketConsumer(WebsocketConsumer):
    def connect(self):
        self.user = self.scope['user']

        if not self.user.is_authenticated:
            self.close(code=401)
            return

        self.room_name = f"chat_{self.user.id}"
        async_to_sync(self.channel_layer.group_add)(self.room_name, self.channel_name)
        connect_user_to_app.delay(self.user.id)

        self.accept()

        self.send(text_data=json.dumps({
            "type": "connection.open",
            "message": "Connected to global socket",
            "user": self.user.full_name,
            "user_id": self.user.id,
        }))

    def disconnect(self, code):
        disconnect_user_from_app.delay(self.user.id)
        return super().disconnect(code)

    def create_conversation(self, user_id_1, user_id_2):
        if user_id_1 == user_id_2:
            return None

        conversation_id = generate_conversation_id(user_id_1, user_id_2)
        conversation, created = Conversation.objects.get_or_create(conversation_id=conversation_id)

        if created:
            conversation.members.add(*[self.user.id, self.receiver.id])
            conversation.refresh_from_db()

        return conversation

    def join_chat(self, payload):
        try:
            self.receiver = User.objects.get(id=payload.get("receiver"))
            conversation = self.create_conversation(self.user.id, self.receiver.id)

            if conversation is None:
                self.send(text_data=json.dumps(
                    {
                        "type": "chat.error",
                        "message": "Something went wrong. Please check the receiver id again. Make sure you are not trying to message yourself"
                    }
                ))
                return
            conversation.currently_in_inbox.add(self.user)
            async_to_sync(self.channel_layer.group_send)(f"chat_{self.user.id}", {
                    "type": "chat.join",
                    "data": {
                        "conversation": conversation.id,
                        "conversation_id": conversation.conversation_id,
                        "receiver": self.receiver.id,
                        "users_ids_who_are_currently_inbox": [ user.id for user in conversation.currently_in_inbox.all()],
                    }
                })
        except Exception as e:
            self.send(text_data=json.dumps({
                "type": "chat.error",
                "message": "No such user found with the provided receiver id"
            }))

    def leave_chat(self, payload):
        try:
            self.receiver = User.objects.get(id=payload.get("receiver"))
            conversation = self.create_conversation(self.user.id, self.receiver.id)
            conversation.currently_in_inbox.remove(self.user)
            async_to_sync(self.channel_layer.group_send)(f"chat_{self.receiver.id}", {
                "type": "chat.leave",
                "data": {
                    "conversation": conversation.id,
                    "conversation_id": conversation.conversation_id,
                }
            })
        except User.DoesNotExist:
            self.send(text_data=json.dumps({
                "type": "chat.error",
                "message": "No such user found with the provided receiver id"
            }))

    def handle_chat_message(self, payload):
        try:
            self.receiver = User.objects.get(id=payload.get("receiver", None))
            payload.update({"sender": self.user.id})
            serializer = SendMessageSerializer(data=payload)

            if not serializer.is_valid():
                errors = {}
                for key in serializer.errors:
                    errors[key] = "".join(serializer.errors[key]) if isinstance(serializer.errors[key], list) else serializer.errors[key]

                return self.send(text_data=json.dumps({
                    "type": "message.field_error",
                    **errors
                }))
            instance = serializer.save()
            message_serializer = MessageSerializer(instance)
            rooms_to_send = (f"chat_{self.user.id}", f"chat_{self.receiver.id}")

            for room in rooms_to_send:
                async_to_sync(self.channel_layer.group_send)(room, {
                    "type": "chat.message",
                    "data": {
                        **message_serializer.data
                    }
                })
        except User.DoesNotExist:
            self.send(text_data=json.dumps({
                "type": "chat.error",
                "message": "No such user found with the provided receiver id"
            }))

    def handle_offer_status(self, payload):
        payload.update({"user": self.user.id})
        serializer = OfferStatusUpdateSerializer(data=payload)

        if not serializer.is_valid():
            errors = {}
            for key in serializer.errors:
                errors[key] = "".join(serializer.errors[key]) if isinstance(serializer.errors[key], list) else \
                serializer.errors[key]

            self.send(text_data=json.dumps({
                "type": "offer_field_error",
                **errors
            }))
            return

        message = serializer.save()
        rooms_to_send = [f"chat_{member.id}" for member in message.conversation.members.all()]

        for room in rooms_to_send:
            async_to_sync(self.channel_layer.group_send)(room, {
                "type": "chat.update_offer",
                "data": {
                    **MessageSerializer(message).data
                }
            })

    def chat_join(self, event):
        self.send(json.dumps(event))

    def chat_leave(self, event):
        self.send(json.dumps(event))

    def chat_message(self, event):
        self.send(json.dumps(event))

    def chat_update_offer(self, event):
        self.send(json.dumps(event))

    def receive(self, text_data=None, bytes_data=None):
        try:
            payload = json.loads(text_data)
            print("message payload", payload)
        except (json.JSONDecodeError, TypeError):
            return  self.send(text_data=json.dumps({
                "type": "chat.error",
                "message": "Invalid Json Payload"
            }))

        chat_type = payload.get("type", None)

        if not chat_type:
            return  self.send(text_data=json.dumps({
                "type": "chat.error",
                "message": "No type defined"
            }))

        if chat_type == "chat.message":
            self.handle_chat_message(payload)

        elif chat_type == "chat.join":
            self.join_chat(payload)

        elif chat_type == "chat.leave":
            self.leave_chat(payload)

        elif chat_type == "chat.update_offer":
            self.handle_offer_status(payload)

        else:
            return  self.send(text_data=json.dumps({
                "type": "chat.error",
                "message": "Unknown type"
            }))
