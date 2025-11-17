from django.urls import path

from .views import (
    PaypalPaymentSuccess,
    PaypalPaymentCancel,
    ConfirmPaypalOrder,
    CancelPaypalOrder,
    StripePaymentSuccess,
    StripePaymentCancel,
    ConfirmStripeOrder,
    ConfirmBoostingPaypalOrder
)

urlpatterns = [
    path("paypal/success-page", PaypalPaymentSuccess.as_view(), name='paypal-payment-success'),
    path("paypal/cancel-page", PaypalPaymentCancel.as_view(), name='paypla-payment-cancel'),
    path("paypal/confirm", ConfirmPaypalOrder.as_view(), name='confirm-paypal-order'),
    path("paypal/boosting/confirm", ConfirmBoostingPaypalOrder.as_view(), name='confirm-paypal-boosting'),
    path("paypal/cancel", CancelPaypalOrder.as_view(), name='cancel-paypal-order'),
    path("stripe/success-page", StripePaymentSuccess.as_view(), name='stripe-payment-success'),
    path("stripe/cancel-page", StripePaymentCancel.as_view(), name='stripe-payment-cancel'),
    path("stripe/confirm", ConfirmStripeOrder.as_view(), name='stripe-confirm-order'),

]
