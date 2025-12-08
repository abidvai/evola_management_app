import json
import stripe

from django.conf import settings
from django.db import transaction
from rest_framework import serializers
from twisted.protocols.amp import Decimal

from core.paypal import PaypalClient

from service.models import Service, Additional
from .models import OrderedService, OrderedAdditional, Order


stripe.api_key = settings.STRIPE_SECRET_KEY


class BookingSerializer(serializers.Serializer):
    service_id = serializers.IntegerField()
    additional_service_ids = serializers.ListField(child=serializers.IntegerField())
    event_time = serializers.TimeField(required=True)
    event_date = serializers.DateField(required=True)
    event_location = serializers.CharField(required=True)

    def validate(self, attrs):
        self.user = self.context.get("user")

        if not self.user:
            raise serializers.ValidationError({"message": "Request context must be passed."})

        self.addtional_services = []

        try:
            self.service = Service.objects.get(id=attrs['service_id'])
        except Service.DoesNotExist:
            raise serializers.ValidationError({"message": "No such service exists with the provided service ID"})
        
        for item_id in attrs['additional_service_ids']:
            try:
                self.addtional_services.append(Additional.objects.get(id=item_id, service=self.service))
            except Additional.DoesNotExist:
                raise serializers.ValidationError({"message": "Please enter valid additional service ids. Either the service with the id does not exist or it is not part of the provided service"})

        return attrs
    
    def save(self, **kwargs):
        user = self.context.get("user")
        
        with transaction.atomic():
            try:
                ordered_service = OrderedService.objects.create(service=self.service, price=self.service.price)
                ordered_additionals = []
                amount = ordered_service.price

                for package in self.addtional_services:
                    additional_service = OrderedAdditional.objects.create(additional=package, price=package.price)
                    ordered_additionals.append(additional_service)
                    amount += additional_service.price

                order = Order.objects.create(
                    service=ordered_service,
                    seller=self.service.seller,
                    user=user,
                    event_time=self.validated_data['event_time'],
                    event_date=self.validated_data['event_date'],
                    location=self.validated_data['event_location'],
                    amount=amount,
                    status="Pending"
                )
                order.additionals.set(ordered_additionals)
                return order
            except Exception as e:
                print("Error creating booking %s" % str(e))
                return {}


class CustomBookingSerializer(serializers.Serializer):
    service_id = serializers.IntegerField()
    additional_service_ids = serializers.ListField(child=serializers.IntegerField())
    event_time = serializers.TimeField(required=True)
    event_date = serializers.DateField(required=True)
    event_location = serializers.CharField(required=True)
    price = serializers.DecimalField(required=True, max_digits=12, decimal_places=2)

    def validate(self, attrs):
        self.user = self.context.get("user")

        if not self.user:
            raise serializers.ValidationError({"message": "Request context must be passed."})

        self.addtional_services = []

        try:
            self.service = Service.objects.get(id=attrs['service_id'])
        except Service.DoesNotExist:
            raise serializers.ValidationError({"message": "No such service exists with the provided service ID"})

        for item_id in attrs['additional_service_ids']:
            try:
                self.addtional_services.append(Additional.objects.get(id=item_id, service=self.service))
            except Additional.DoesNotExist:
                raise serializers.ValidationError({
                    "message": "Please enter valid additional service ids. Either the service with the id does not exist or it is not part of the provided service"
                })

        return attrs

    def save(self, **kwargs):
        user = self.context.get("user")

        with transaction.atomic():
            try:
                ordered_service = OrderedService.objects.create(service=self.service, price=self.service.price)
                ordered_additionals = []

                for package in self.addtional_services:
                    additional_service = OrderedAdditional.objects.create(additional=package, price=package.price)
                    ordered_additionals.append(additional_service)

                order = Order.objects.create(
                    service=ordered_service,
                    seller=self.service.seller,
                    user=user,
                    event_time=self.validated_data['event_time'],
                    event_date=self.validated_data['event_date'],
                    location=self.validated_data['event_location'],
                    amount=self.validated_data['price'],
                    status="Accepted"
                )
                order.additionals.set(ordered_additionals)
                return order
            except Exception as e:
                print("Error creating booking %s" % str(e))
                return {}


class CheckoutSerializer(serializers.Serializer):
    PAYMENT_CHOICES = ('Stripe', 'Paypal', "Klarna")

    order_id = serializers.IntegerField()
    payment_method_type = serializers.ChoiceField(choices=PAYMENT_CHOICES)

    def validate(self, attrs):
        request = self.context.get("request")
        self.user = request.user
        order_id = attrs.get("order_id")

        try:
            self.order = Order.objects.get(id=order_id, user=self.user)

            if self.order.paid:
                raise serializers.ValidationError({"message": "The order is already active"})

            if self.order.status != "Accepted":
                raise serializers.ValidationError({"message": "Your order status is '%s'. You can't pay for this order" % self.order.status})
            
        except Order.DoesNotExist:
            raise serializers.ValidationError({"message": "No user order found with the following order ID"})
        
        if not request:
            raise serializers.ValidationError({"message": "Request context must be passed"})
        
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
            "order_id": int(self.order.id),
            "payment_method_type": method
        }
        line_items = [
            {
            'price_data': {
                'currency': 'usd',
                'product_data': {
                    'name': self.order.service.service.title,
                },
                'unit_amount': int(self.order.service.price * 100),
            },
            'quantity': 1,
            }
        ]

        for item in self.order.additionals.all():
            line_items.append(
                {
                'price_data': {
                    'currency': 'usd',
                    'product_data': {
                        'name': item.additional.title,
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
            "name": self.order.service.service.title,
            "unit_amount": {
                "currency_code": "USD",
                "value": f"{self.order.service.price:.2f}"
            },
            "quantity": "1"
        }]

        base_amount = self.order.service.price

        for item in self.order.additionals.all():
            items.append({
                "name": item.additional.title,
                "unit_amount": {
                    "currency_code": "USD",
                    "value": f"{item.additional.price:.2f}"
                },
                "quantity": "1"
            })
            base_amount += item.additional.price

        total = self.order.amount

        order_id, checkout_url = paypal.create_order(
            total_amount=total, line_items=items,
            success_url=settings.PAYPAL_SUCCESS_URL,
            cancel_url=settings.PAYPAL_CANCEL_URL
        )

        if not checkout_url or not order_id:
            return serializers.ValidationError({"message": "Can't process payment. Something went wrong"})

        self.order.paypal_tracking_id = order_id
        self.order.save()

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

    def to_representation(self, instance):
        response = super().to_representation(instance)
        additional = instance.additional
        response.update({
            "title": additional.title,
            "image": additional.image.url,
            "description": additional.description
        })
        response.pop("additional")
        return response


class OrderSerializer(serializers.ModelSerializer):
    class Meta:
        model = Order
        fields = (
            "id",
            "order_id",
            "service",
            "seller",
            "user",
            "additionals",
            "event_time",
            "event_date",
            "location",
            "amount",
            "status",
            "paid",
            "ordered",
        )

    def to_representation(self, instance):
        response = super().to_representation(instance)
        service = instance.service.service
        seller = instance.seller
        additionals = [ {"title": a.additional.title, "price": a.additional.price} for a in instance.additionals.all()]
        response['service'] = {"id": service.id,
                               "title": service.title,
                               "category": service.category.title,
                               "price": instance.service.price,
                               "cover_photo": service.get_cover_photo()}
        response['seller'] = {
            "full_name": seller.full_name,
            "email_address": seller.email_address,
            "phone_number": seller.phone_number,
            "photo": seller.get_photo()
        }
        response['additionals'] = additionals
        try:
            response['payment_method'] = instance.payment.method
        except Exception as e:
            print(str(e))
        return response

    def return_invalid_update_response(self, current_status: str, instance: Order):
        raise serializers.ValidationError(
            {
                "id": instance.id,
                "status": current_status,
                "success": bool(False),
                "message": "Can't update"
            }
        )

    def validate_action(self, order_status: str, instance: Order):
        current_status = instance.status

        if current_status in ("Completed", "Cancelled"):
            self.return_invalid_update_response(current_status, instance)

        if current_status == "Accepted" and order_status not in ("Pending", "Cancelled", "Accepted"):
            self.return_invalid_update_response(current_status, instance)

        if current_status == "Pending" and order_status not in ("Accepted", "Cancelled", "Pending"):
            self.return_invalid_update_response(current_status, instance)

        if current_status == "Active" and order_status not in ("Completed", "Active"):
            self.return_invalid_update_response(current_status, instance)

        return True

    def update(self, instance, validated_data):
        order_status = validated_data.get("status")
        self.validate_action(order_status, instance)
        return super().update(instance, validated_data)
