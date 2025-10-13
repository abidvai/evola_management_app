from django.urls import path

from .views import (
    SendImageMessage,
    ListConversation,
    ConversationMessages
)


urlpatterns = [
    path("send-image", SendImageMessage.as_view(), name='send-image'),
    path("conversations", ListConversation.as_view(), name='list-conversations'),
    path("conversation/<int:pk>/messages", ConversationMessages.as_view(), name='conversation-messages'),
]
