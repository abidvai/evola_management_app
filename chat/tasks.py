from asgiref.sync import async_to_sync

from celery import shared_task
from channels.layers import get_channel_layer


@shared_task
def send_message_to_channels(rooms, payload):
    channel_layer = get_channel_layer()
    print(payload)
    for room in rooms:
        async_to_sync(channel_layer.group_send)(room, payload)
