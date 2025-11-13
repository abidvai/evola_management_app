from django.db import models
from django.conf import settings

from core.models import Timestamp
from service.models import Service, Additional, Offer

from .utils import generate_order_id


class OrderedService(models.Model):
    service = models.ForeignKey(Service, related_name='ordered', on_delete=models.CASCADE)
    price = models.DecimalField(max_digits=12, decimal_places=2)

    def __str__(self):
        return self.service.title


class OrderedAdditional(models.Model):
    additional = models.ForeignKey(Additional, related_name='ordered', on_delete=models.CASCADE)
    price = models.DecimalField(max_digits=12, decimal_places=2)

    def __str__(self):
        return self.additional.title


class Order(Timestamp):
    ORDER_STATUS = (
        ("Active", "Active"), # Paid, yet to Serve
        ("Pending", "Pending"), # Received but not Accepted
        ("Accepted", "Accepted"), # Accepted
        ("Completed", "Completed"), # Complete/Served
        ("Cancelled", "Cancelled"), # Cancelled
    )
    ORDER_TYPE = (
        ("Regular", "Regular"),
        ("Custom", "Custom")
    )
    order_id = models.CharField(
        max_length=40,
        null=True,
        blank=True,
        db_index=True,
    )
    paypal_tracking_id = models.CharField(
        max_length=40,
        null=True,
        blank=True,
        db_index=True,
        unique=True,
        help_text="track order for paypal payment"
    )
    service = models.OneToOneField(OrderedService, related_name='order', on_delete=models.CASCADE)
    seller = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='received_orders', on_delete=models.CASCADE)
    offer = models.ForeignKey(Offer, null=True, blank=True, on_delete=models.SET_NULL)
    user = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='orders', on_delete=models.CASCADE)
    additionals = models.ManyToManyField(OrderedAdditional, blank=False)
    event_time = models.TimeField()
    event_date = models.DateField()
    location = models.CharField(max_length=250)
    amount = models.DecimalField(max_digits=12, decimal_places=2)
    status = models.CharField(max_length=20, choices=ORDER_STATUS)
    paid = models.BooleanField(default=False)
    ordered = models.BooleanField(default=False)
    description = models.TextField(null=True, blank=True)
    order_type = models.CharField(max_length=20, choices=ORDER_TYPE, default="Regular")

    def save(self, *args, **kwargs):
        if not self.order_id:
            self.order_id = generate_order_id()
            # Optional: ensure uniqueness by regenerating if exists
            while Order.objects.filter(order_id=self.order_id).exists():
                self.order_id = generate_order_id()
        super().save(*args, **kwargs)

    def __str__(self):
        return self.user.full_name
    

class Payment(Timestamp):
    PAYMENT_METHODS = (
        ("Stripe", "Stripe"),
        ("Paypal", "Paypal"),
        ("Klarna", "Klarna")
    )
    order = models.OneToOneField(Order, related_name='payment', on_delete=models.CASCADE)
    method = models.CharField(max_length=20, choices=PAYMENT_METHODS)
    # Stripe fields
    stripe_session_id = models.CharField(max_length=255, blank=True, null=True)
    stripe_payment_intent = models.CharField(max_length=255, blank=True, null=True)

    # PayPal fields
    paypal_order_id = models.CharField(max_length=255, blank=True, null=True)
    paypal_capture_id = models.CharField(max_length=255, blank=True, null=True)

    success_data = models.JSONField(default=dict)
    
    def __str__(self):
        return self.order.user.full_name
