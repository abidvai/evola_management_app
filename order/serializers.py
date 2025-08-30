import stripe

from django.conf import settings
from rest_framework import serializers

from service.models import Service, Additional


stripe.api_key = settings.STRIPE_SECRET_KEY

class CheckoutSerializer(serializers.Serializer):
    service_id = serializers.IntegerField()
    additional_service_ids = serializers.ListField(child=serializers.IntegerField())
    event_time = serializers.TimeField(required=True)
    event_date = serializers.DateField(required=True)
    event_location = serializers.CharField(required=True)

    def validate(self, attrs):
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
    
    def save(self, **kwargs):
        request = self.context.get("request")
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
                line_items=line_items,
                mode='payment',
                success_url=settings.STRIPE_SUCCESS_URL,
                cancel_url=settings.STRIPE_CANCEL_URL,
                customer_email=request.user.email_address,
                metadata={
                    'user_id': request.user.id,
                    "service_id": self.service.id
                }
            )
        response = {
            "checkout_url": session['url']
        }
        return response
    
        