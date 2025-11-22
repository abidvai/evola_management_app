from django.contrib import admin

from .models import Conversation, Message

@admin.register(Conversation)
class ConversationAdmin(admin.ModelAdmin):
    list_display = ["__str__", "conversation_users", ]

    def conversation_users(self, obj):
        return " And ".join([ member.full_name for member in obj.members.all()])

    conversation_users.short_description = "Members"


@admin.register(Message)
class MessageAdmin(admin.ModelAdmin):
    list_display = ["__str__", "id", "message_type", "sender", "receiver", ]
    list_filter = ['conversation', ]

