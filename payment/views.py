import stripe

from django.db.models import F
from django.views import generic
from django.conf import settings
from django.utils import timezone
from django.http import JsonResponse
from rest_framework import status
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from authentication.serializers import BaseOtpSerializer
from core.paypal import PaypalClient

from seller.models import Ledger
from order.models import Order, Payment
from boosting.models import BoostedService, OrderedPlan, Payment as BoostingPayment

stripe.api_key = settings.STRIPE_SECRET_KEY


class PaypalPaymentSuccess(generic.View):
    def get(self, *args, **kwargs):
        response = {
            "id": "1JD69882TU585313F",
            "status": "COMPLETED",
            "payment_source": {
                "paypal": {
                "email_address": "sb-tadhj32930317@personal.example.com",
                "account_id": "THLFKFYQ4MHJL",
                "account_status": "VERIFIED",
                "name": {
                    "given_name": "Nabil",
                    "surname": "Moiun"
                },
                "address": {
                    "country_code": "US"
                }
                }
            },
            "purchase_units": [
                {
                "reference_id": "default",
                "shipping": {
                    "name": {
                    "full_name": "Nabil Moiun"
                    },
                    "address": {
                    "address_line_1": "1 Main St",
                    "admin_area_2": "San Jose",
                    "admin_area_1": "CA",
                    "postal_code": "95131",
                    "country_code": "US"
                    }
                },
                "payments": {
                    "captures": [
                    {
                        "id": "5MD40478XJ869562T",
                        "status": "COMPLETED",
                        "amount": {
                        "currency_code": "USD",
                        "value": "2.00"
                        },
                        "final_capture": True,
                        "seller_protection": {
                        "status": "ELIGIBLE",
                        "dispute_categories": [
                            "ITEM_NOT_RECEIVED",
                            "UNAUTHORIZED_TRANSACTION"
                        ]
                        },
                        "seller_receivable_breakdown": {
                        "gross_amount": {
                            "currency_code": "USD",
                            "value": "2.00"
                        },
                        "paypal_fee": {
                            "currency_code": "USD",
                            "value": "0.56"
                        },
                        "net_amount": {
                            "currency_code": "USD",
                            "value": "1.44"
                        }
                        },
                        "links": [
                        {
                            "href": "https://api.sandbox.paypal.com/v2/payments/captures/5MD40478XJ869562T",
                            "rel": "self",
                            "method": "GET"
                        },
                        {
                            "href": "https://api.sandbox.paypal.com/v2/payments/captures/5MD40478XJ869562T/refund",
                            "rel": "refund",
                            "method": "POST"
                        },
                        {
                            "href": "https://api.sandbox.paypal.com/v2/checkout/orders/1JD69882TU585313F",
                            "rel": "up",
                            "method": "GET"
                        }
                        ],
                        "create_time": "2025-08-31T06:20:22Z",
                        "update_time": "2025-08-31T06:20:22Z"
                    }
                    ]
                }
                }
            ],
            "payer": {
                "name": {
                "given_name": "Nabil",
                "surname": "Moiun"
                },
                "email_address": "sb-tadhj32930317@personal.example.com",
                "payer_id": "THLFKFYQ4MHJL",
                "address": {
                "country_code": "US"
                }
            },
            "links": [
                {
                "href": "https://api.sandbox.paypal.com/v2/checkout/orders/1JD69882TU585313F",
                "rel": "self",
                "method": "GET"
                }
            ]
            }
        on_success = "http://localhost:8000/user/payment/success/?token=1JD69882TU585313F&PayerID=THLFKFYQ4MHJL"
        order_id = self.request.GET.get("token", None)

        if not order_id:
            return JsonResponse({"message": "Invalid request", "success": False}, status=400)

        return JsonResponse("Payment is successfull", safe=False)
    

class PaypalPaymentCancel(generic.View):
    def get(self, *args, **kwargs):
        return JsonResponse("Payment is cancelled", safe=False)
    

class ConfirmPaypalOrder(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        order_id = self.request.data.get("order_id")
        
        if not order_id:
            return Response({"message": "Order id is required", "success": False}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            order = Order.objects.get(paypal_tracking_id=order_id)
            paypal = PaypalClient(client_id=settings.PAYPAL_CLIENT_ID, client_secret=settings.PAYPAL_CLIENT_SECRET)
            response = paypal.capture_order(order_id)
            capture_id = response["purchase_units"][0]["payments"]["captures"][0]["id"]
            
            order.status = "Active"
            order.ordered = True
            order.paid = True
            order.save()

            if order.offer is not None:
                offer = order.offer
                offer.status = "Active"
                offer.save(update_fields=['status'])

            Payment.objects.get_or_create(
                order=order,
                method="Paypal",
                paypal_order_id=order_id,
                paypal_capture_id=capture_id,
                success_data=response
            )
            Ledger.objects.filter(user__id=order.seller.id).update(balance=F("balance") + order.amount)
            return Response({"message": "Payment is successful", "success": True}, status=status.HTTP_201_CREATED)
            
        except Order.DoesNotExist:
            return Response({"message": "No such order with the provided order id", "success": False}, status=status.HTTP_400_BAD_REQUEST)


class CancelPaypalOrder(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        order_id = self.request.data.get("order_id")
        
        if not order_id:
            return Response({"message": "Order id is required", "success": False}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            return Response({"message": "Order Cancelled", "success": True}, status=status.HTTP_201_CREATED)
        
        except Order.DoesNotExist:
            return Response({"message": "No such order with the provided order id", "success": False}, status=status.HTTP_400_BAD_REQUEST)


class StripePaymentSuccess(generic.View):
    def get(self, *args, **kwargs):
        return JsonResponse("Payment is successfull", safe=False)
    

class StripePaymentCancel(generic.View):
    def get(self, *args, **kwargs):
        return JsonResponse("Payment is cancelled", safe=False)
  

class ConfirmStripeOrder(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        order_id = self.request.data.get("order_id")
        
        if not order_id:
            return Response({"message": "Order id is required", "success": False}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            checkout_session = stripe.checkout.Session.retrieve(id=order_id)
            return Response({"success": checkout_session.payment_status == "paid", "payment_status": checkout_session.payment_status})
        except Exception as e:
            return Response({"message": str(e), "success": False}, status=status.HTTP_400_BAD_REQUEST)


class ConfirmBoostingPaypalOrder(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        order_id = self.request.data.get("order_id")

        if not order_id:
            return Response({"message": "Order id is required", "success": False}, status=status.HTTP_400_BAD_REQUEST)

        try:
            order = OrderedPlan.objects.get(order_id=order_id)
            paypal = PaypalClient(client_id=settings.PAYPAL_CLIENT_ID, client_secret=settings.PAYPAL_CLIENT_SECRET)
            response = paypal.capture_order(order_id)
            capture_id = response["purchase_units"][0]["payments"]["captures"][0]["id"]

            order.status = "Active"
            order.save()

            boosted_service = BoostedService.objects.create(
                plan=order.plan,
                service=order.service,
                is_active=True
            )

            BoostingPayment.objects.create(
                user=order.user,
                boosted_service=boosted_service
            )

            return Response({"message": "Payment is successful", "success": True}, status=status.HTTP_201_CREATED)

        except Order.DoesNotExist:
            return Response({"message": "No such order with the provided order id", "success": False},
                            status=status.HTTP_400_BAD_REQUEST)
