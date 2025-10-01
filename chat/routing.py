from django.urls import path

from .consumers import SocketConsumer


websocket_urlpatterns = [
    path("ws/chat", SocketConsumer.as_asgi(), name='socket-consumer'),
]