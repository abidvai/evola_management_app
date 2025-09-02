import json
import stripe
from decimal import Decimal

from django.db.models import F
from django.views import generic
from django.conf import settings
from django.http import JsonResponse
from django.contrib.auth import get_user_model
from django.utils.decorators import method_decorator
from django.views.decorators.csrf import csrf_exempt

from core.paypal import PaypalClient

from seller.models import Ledger
from service.models import Service, Additional
from order.models import Order, Payment, OrderedService, OrderedAdditional


stripe.api_key = settings.STRIPE_SECRET_KEY

@method_decorator(csrf_exempt, name='dispatch')
class PaypalWebhook(generic.View):
    def post(self, request, *args, **kwargs):
        webhook_body = request.body
        headers = request.headers
        paypal = PaypalClient(client_id=settings.PAYPAL_CLIENT_ID, client_secret=settings.PAYPAL_CLIENT_SECRET)
        
        # is_valid = paypal.validate_paypal_webhook(headers, webhook_body)

        # if not is_valid:
        #     print("invalid webhook")
        #     return JsonResponse({"message": "Invalid webhook"}, status=400)

        data = json.loads(webhook_body)
        event_type = data.get("event_type")
        print("received event", event_type)
        
        with open(f"{event_type}.json", "w") as f:
            json.dump(data, f, indent=4)

        # Example: Handle completed payment
        if event_type == "PAYMENT.CAPTURE.COMPLETED":
            capture = data["resource"]
            order_id = capture.get("supplementary_data", {}).get("related_ids", {}).get("order_id")
            capture_id = capture["id"]
            amount = capture["amount"]["value"]

            try:
                order = Order.objects.get(order_id=order_id, ordered=False)
                order.status = "Pending"
                order.ordered = True
                order.save()

                Payment.objects.create(
                    order=order,
                    method="Paypal",
                    paypal_order_id=order_id,
                    paypal_capture_id=capture_id,
                    success_data=data
                )
            except Order.DoesNotExist:
                print("Invaild order id")
                pass

        return JsonResponse({"message": "Payment successful"}, status=200)


@method_decorator(csrf_exempt, name='dispatch')
class StripeWebhook(generic.View):

    def handle_one_time_payment(self, session_data):
        metadata = session_data['metadata']
        user = get_user_model().objects.get(id=int(metadata['user_id']))
        amount = Decimal(str(session_data['amount_total'] / 100))
        additional_service_ids = json.loads(metadata['additional_service_ids'])
        service = Service.objects.get(id=metadata['service_id'])
        ordered_service = OrderedService.objects.create(service=service, price=service.price)
        addtional_services = Additional.objects.filter(id__in=additional_service_ids)
        ordered_additionals = []

        for package in addtional_services:
            ordered_additionals.append(OrderedAdditional.objects.create(additional=package, price=package.price))
        
        order = Order.objects.create(
            service=ordered_service,
            seller=service.seller,
            user=user,
            event_time=metadata['event_time'],
            event_date=metadata['event_date'],
            location=metadata['event_location'],
            amount=amount,
            status="Pending",
            ordered=True
        )
        order.additionals.set(ordered_additionals)

        Payment.objects.get_or_create(
            order=order,
            method=metadata['payment_method_type'],
            stripe_session_id=session_data['id'],
            stripe_payment_intent=session_data['payment_intent'],
            success_data=session_data
        )
        Ledger.objects.filter(user__id=order.seller.id).update(balance=F("balance") + order.amount)
        
    def post(self, *args, **kwargs):
        payload = self.request.body

        try:
            event = json.loads(payload)
        except json.decoder.JSONDecodeError as e:
            print('⚠️  Webhook error while parsing basic request.' + str(e))
            return JsonResponse("Unsuccessful", safe=False)

        if settings.STRIPE_WEBHOOK_KEY:
            # Only verify the event if there is an endpoint secret defined
            # Otherwise use the basic event deserialized with json
            sig_header = self.request.headers.get('stripe-signature')
            try:
                event = stripe.Webhook.construct_event(
                    payload, sig_header, settings.STRIPE_WEBHOOK_KEY
                )
            except stripe.error.SignatureVerificationError as e:
                print('⚠️  Webhook signature verification failed.' + str(e))
                return JsonResponse("Unsuccessful", safe=False)

        # Handle the event
        if event and event['type'] == 'checkout.session.completed':

            session = event['data']['object']  # contains a stripe.PaymentIntent
            # Then define and call a method to handle the successful payment intent.
            mode = session['mode']

            if mode == "subscription":
                ...
                
            elif mode == "payment":
                self.handle_one_time_payment(session)

        else:
            # Unexpected event type
            print('Unhandled event type {}'.format(event['type']))

        return JsonResponse("Success", safe=False)
