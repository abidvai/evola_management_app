from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.response import Response

from .permissions import DoesBelongToInbox
from .models import Conversation, Message
from .tasks import send_message_to_channels
from .serializers import (
    SendImageMessageSerializer,
    MessageSerializer,
    ConversationSerializer
)


class SendImageMessage(generics.GenericAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    parser_classes = [parsers.FormParser, parsers.MultiPartParser, ]
    serializer_class = SendImageMessageSerializer

    def post(self, *args, **kwargs):
        sender = self.request.user
        data = self.request.data.copy()
        data.update({"sender": sender.id})
        serializer = self.get_serializer(data=data)
        serializer.is_valid(raise_exception=True)
        instance = serializer.save()
        response = MessageSerializer(instance).data
        rooms_to_send = (
            f"chat_{sender.id}",
            f"chat_{instance.receiver.id}"
        )
        send_message_to_channels.delay(rooms_to_send, {
            "type": "chat.message",
            "data": {
                **response
            }
        })
        return Response(response, status=status.HTTP_201_CREATED)


class ListConversation(generics.ListAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = ConversationSerializer

    def get_queryset(self):
        return self.request.user.conversations.all().order_by("-last_message_at")


class ConversationMessages(generics.RetrieveAPIView):
    permission_classes = [DoesBelongToInbox, ]
    serializer_class = ConversationSerializer

    def get_queryset(self):
        return self.request.user.conversations.all()

    def retrieve(self, request, *args, **kwargs):
        instance = self.get_object()
        messages = Message.objects.filter(conversation=instance)
        serializer = MessageSerializer(messages, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)


