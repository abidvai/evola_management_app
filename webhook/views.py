import json

from django.views import generic
from django.conf import settings
from django.utils.decorators import method_decorator
from django.views.decorators.csrf import csrf_exempt
from django.http import JsonResponse

from core.paypal import PaypalClient

from order.models import Order, Payment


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
                order.status = "Completed"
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
