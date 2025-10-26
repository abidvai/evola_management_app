from asgiref.sync import async_to_sync

from django.utils import timezone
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
    try:
        user = get_user_model().objects.get(id=user_id)
        user.is_online = False
        user.save()
        conversations = user.conversations.all()

        for conv in conversations:
            conv.currently_in_inbox.remove(user)
    except Exception as e:
        print("Error updating database while connecting: ", str(e))


@shared_task
def connect_user_to_app(user_id):
    try:
        user = get_user_model().objects.get(id=user_id)
        user.is_online = True
        user.last_login = timezone.now()
        user.save(update_fields=['is_online', "last_login", ])
    except\
            Exception as e:
        print("Error updating database while connecting: ", str(e))
