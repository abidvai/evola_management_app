from asgiref.sync import async_to_sync

from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.response import Response

from channels.layers import get_channel_layer

from .tasks import send_message_to_channels
from .serializers import SendImageMessageSerializer, MessageSerializer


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
