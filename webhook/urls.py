from django.urls import path

from .views import PaypalWebhook


urlpatterns = [
    path("paypal/", PaypalWebhook.as_view(), name='paypal-webhook'),
]