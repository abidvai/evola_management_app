from django.urls import path

from .views import SendImageMessage


urlpatterns = [
    path("send-image", SendImageMessage.as_view(), name='send-image'),
]