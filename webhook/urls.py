from django.urls import path

from .views import PaypalWebhook, StripeWebhook


urlpatterns = [
    path("paypal/", PaypalWebhook.as_view(), name='paypal-webhook'),
    path("stripe/", StripeWebhook.as_view(), name='stripe-webhook'),
]