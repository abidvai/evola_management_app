from asgiref.sync import async_to_sync

from django.contrib.auth import get_user_model

from celery import shared_task
from channels.layers import get_channel_layer


@shared_task
def send_message_to_channels(rooms, payload):
    channel_layer = get_channel_layer()

    for room in rooms:
        async_to_sync(channel_layer.group_send)(room, payload)


@shared_task
def disconnect_user_from_app(user_id):
    user = get_user_model().objects.get(id=user_id)
    user.is_online = False
    user.save()
    conversations = user.conversations.all()

    for conv in conversations:
        conv.currently_in_inbox.remove(user)


@shared_task
def connect_user_to_app(user_id):
    user = get_user_model().objects.get(id=user_id)
    user.is_online = True
    user.save()
