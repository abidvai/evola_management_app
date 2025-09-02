import json
import stripe

from django.conf import settings
from django.db import transaction
from rest_framework import serializers

from core.paypal import PaypalClient

from service.models import Service, Additional
from .models import OrderedService, OrderedAdditional, Order


stripe.api_key = settings.STRIPE_SECRET_KEY


class CheckoutSerializer(serializers.Serializer):
    PAYMENT_CHOICES = ('Stripe', 'Paypal', "Klarna")

    service_id = serializers.IntegerField()
    additional_service_ids = serializers.ListField(child=serializers.IntegerField())
    event_time = serializers.TimeField(required=True)
    event_date = serializers.DateField(required=True)
    event_location = serializers.CharField(required=True)
    payment_method_type = serializers.ChoiceField(choices=PAYMENT_CHOICES)

    def validate(self, attrs):
        request = self.context.get("request")
        
        if not request:
            raise serializers.ValidationError({"message": "Request context must be passed"})
        
        self.user = request.user
        
        self.addtional_services = []

        try:
            self.service = Service.objects.get(id=attrs['service_id'])
        except Service.DoesNotExist:
            raise serializers.ValidationError({"message": "No such service exists with the provided service ID"})
        
        for item_id in attrs['additional_service_ids']:
            try:
                self.addtional_services.append(Additional.objects.get(id=item_id))
            except Additional.DoesNotExist:
                raise serializers.ValidationError({"message": "Please enter valid additional service ids"})

        return attrs
    
    def stripe_checkout(self, **kwargs):
        request = self.context.get("request")
        
        if not request:
            raise serializers.ValidationError({"message": "You must pass Request as context"})
        
        user = request.user
        method = self.validated_data['payment_method_type']
        payment_method_types = ['card'] if method == "Stripe" else ['klarna']

        metadata = {
            "user_id": user.id,
            "additional_service_ids": json.dumps(self.validated_data['additional_service_ids']),
            "service_id": self.service.id,
            "event_time": self.validated_data['event_time'],
            "event_date": self.validated_data['event_date'],
            "event_location": self.validated_data['event_location'],
            "payment_method_type": method
        }
        line_items = [
            {
            'price_data': {
                'currency': 'usd',
                'product_data': {
                    'name': self.service.title,
                },
                'unit_amount': int(self.service.price * 100),
            },
            'quantity': 1,
            }
        ]

        for item in self.addtional_services:
            line_items.append(
                {
                'price_data': {
                    'currency': 'usd',
                    'product_data': {
                        'name': item.title,
                    },
                    'unit_amount': int(item.price * 100),
                },
                'quantity': 1,
                }
            )
        
        session = stripe.checkout.Session.create(
            payment_method_types=payment_method_types,
            line_items=line_items,
            mode='payment',
            success_url=settings.STRIPE_SUCCESS_URL + f"?session_id={{CHECKOUT_SESSION_ID}}",
            cancel_url=settings.STRIPE_CANCEL_URL + f"?session_id={{CHECKOUT_SESSION_ID}}",
            customer_email=request.user.email_address,
            metadata=metadata
        )
        
        return session['url']
    
    def paypal_checkout(self, **kwargs):
        
        paypal = PaypalClient(
            client_id=settings.PAYPAL_CLIENT_ID,
            client_secret=settings.PAYPAL_CLIENT_SECRET
        )

        items = [{
            "name": self.service.title,
            "unit_amount": {
                "currency_code": "USD",
                "value": f"{self.service.price:.2f}"
            },
            "quantity": "1"
        }]

        for item in self.addtional_services:
            items.append({
                "name": item.title,
                "unit_amount": {
                    "currency_code": "USD",
                    "value": f"{item.price:.2f}"
                },
                "quantity": "1"
            })

        total = self.service.price + sum([a.price for a in self.addtional_services])
        
        order_id, checkout_url = paypal.create_order(line_items=items, total_amount=total)

        if not checkout_url or not order_id:
            return serializers.ValidationError({"message": "Can't process payment. Something went wrong"})
        
        else:
            with transaction.atomic():
                ordered_service = OrderedService.objects.create(service=self.service, price=self.service.price)
                
                ordered_additionals = []

                for package in self.addtional_services:
                    ordered_additionals.append(OrderedAdditional.objects.create(additional=package, price=package.price))
                
                order = Order.objects.create(
                    order_id=order_id,
                    service=ordered_service,
                    seller=self.service.seller,
                    user=self.user,
                    event_time=self.validated_data['event_time'],
                    event_date=self.validated_data['event_date'],
                    location=self.validated_data['event_date'],
                    amount=total,
                    status="In Progress"
                )
                order.additionals.set(ordered_additionals)

                return checkout_url
    
    def save(self, **kwargs):
        payment_method_type = self.validated_data['payment_method_type']
        
        if payment_method_type == "Stripe" or payment_method_type == "Klarna":
            return {"checkout_url": self.stripe_checkout(**kwargs)}
        
        elif payment_method_type == "Paypal":
            return {"checkout_url": self.paypal_checkout(**kwargs)}


class OrderedServiceSerializer(serializers.ModelSerializer):
    class Meta:
        model = OrderedService
        fields = (
            "service",
            "price",
        )


class OrderedAdditionalSerializer(serializers.ModelSerializer):
    class Meta:
        model = OrderedAdditional
        fields = (
            "id",
            "additional",
            "price"
        )


class OrderSerializer(serializers.ModelSerializer):
    class Meta:
        model = Order
        fields = (
            "id",
            # "order_id",
            "service",
            "seller",
            "user",
            "additionals",
            "event_time",
            "event_date",
            "location",
            "amount",
            "status",
            "ordered",
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        service = instance.service.service
        seller = instance.seller
        additionals = [ {"title": a.additional.title, "price": a.additional.price} for a in instance.additionals.all()]
        response['service'] = {"title": service.title, "category": service.category.title, "cover_photo": service.get_cover_photo()}
        response['seller'] = {"full_name": seller.full_name, "photo": seller.get_photo()}
        response['additionals'] = additionals
        response['payment_method'] = instance.payment.method
        return response
    