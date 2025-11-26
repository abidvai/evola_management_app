from django.db import models
from django.conf import settings

from service.models import Offer, Service


class Conversation(models.Model):
    conversation_id = models.CharField(max_length=250, unique=True)
    members = models.ManyToManyField(settings.AUTH_USER_MODEL, blank=False, related_name="conversations")
    currently_in_inbox = models.ManyToManyField(settings.AUTH_USER_MODEL, related_name="in_inboxes", blank=True)
    created_at = models.DateField(auto_now_add=True)
    last_message_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.conversation_id


class Message(models.Model):
    MESSAGE_TYPE = (
        ("Text", "Text"),
        ("Offer", "Offer"),
        ("Media", "Media")
    )
    conversation = models.ForeignKey(Conversation, related_name='messages', on_delete=models.CASCADE)
    sender = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='sent_messages', on_delete=models.CASCADE)
    receiver = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='received_messages', on_delete=models.CASCADE)
    text = models.TextField(null=True, blank=True)
    service = models.ForeignKey(Service, null=True, blank=True, on_delete=models.SET)
    offer = models.OneToOneField(Offer, null=True, blank=True, on_delete=models.SET_NULL)
    media = models.ImageField(null=True, blank=True, upload_to="message_attachments")
    message_type = models.CharField(max_length=10, choices=MESSAGE_TYPE)
    seen = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ['-id']

    def __str__(self):
        return f"{self.sender.full_name} sent msg to {self.receiver.full_name}"

    def get_media_url(self):
        url = None
        try:
            url = f"{settings.DOMAIN}{self.media.url}"
        except Exception:
            ...
        return url
