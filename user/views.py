from django.views import generic
from django.conf import settings
from django.http import JsonResponse
from django.shortcuts import get_object_or_404
from django.contrib.auth import get_user_model

from rest_framework import status
from rest_framework import generics
from rest_framework import  parsers
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from core.paypal import PaypalClient

from service.models import Saved, Service
from service.serializers import SavedServiceSerializer

from order.serializers import CheckoutSerializer

from .permissions import AccountOwner
from .serializers import (
    UserSerializer,
)

class UpdateUser(generics.UpdateAPIView):
    permission_classes = [AccountOwner, ]
    serializer_class = UserSerializer
    lookup_field = "pk"
    queryset = get_user_model().objects.all()


class Retrieve(generics.GenericAPIView):
    permission_classes = [permissions.IsAuthenticated,]
    serializer_class = UserSerializer

    def get(self, *args, **kwargs):
        serializer = UserSerializer(self.request.user)
        return Response(serializer.data, status=status.HTTP_200_OK)


class Update(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def put(self, *args, **kwargs):
        user = self.request.user
        serializer = UserSerializer(instance=user, data=self.request.data, partial=True)
        serializer.is_valid(raise_exception=True)
        serializer.save()
        return Response(serializer.data, status=status.HTTP_201_CREATED)


class UploadProfilePhoto(APIView):
    permission_classes = [permissions.IsAuthenticated, ]
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]

    def post(self, *args, **kwargs):
        photo = self.request.FILES.get("photo", None)
        user = self.request.user

        if photo:
            user.photo = photo
            user.save()

        return Response({"photo": user.get_photo()}, status=status.HTTP_201_CREATED)


class ViewUserDetails(generics.RetrieveAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = UserSerializer
    queryset = get_user_model().objects.all()

    def retrieve(self, request, *args, **kwargs):
        instance = self.get_object()
        serializer = self.get_serializer(instance)
        data = serializer.data
        fields_to_exclude = ("user_id", "email_address", "is_active", "is_individual", "cover_photo", "team_size", "created_at", )

        for field in fields_to_exclude:
            data.pop(field)

        return Response(data)


class Delete(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def delete(self, *args, **kwargs):
        User = get_user_model()
        User.objects.filter(id=self.request.user.id).delete()
        return Response(status=status.HTTP_204_NO_CONTENT)


class SaveService(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        service_id = kwargs.get("service_id")
        service = get_object_or_404(Service, id=service_id)
        saved_service, _ = Saved.objects.get_or_create(user=self.request.user, service=service)
        serializer = SavedServiceSerializer(saved_service)
        return Response(serializer.data, status=status.HTTP_201_CREATED)


class ListSavedService(generics.ListAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SavedServiceSerializer
    
    def get_queryset(self):
        return self.request.user.saved_services.all()


class RemoveSavedService(generics.DestroyAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SavedServiceSerializer

    def get_queryset(self):
        return Saved.objects.filter(user=self.request.user)


class CreateCheckoutSession(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        serializer = CheckoutSerializer(data=self.request.data, context={"request": self.request})
        serializer.is_valid(raise_exception=True)
        response = serializer.save()
        return Response(response, status=status.HTTP_201_CREATED)


class PaymentSuccess(generic.View):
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
        on_success = "http://localhost:8000/api/user/payment/success/?token=2L7660605B1105228&PayerID=THLFKFYQ4MHJL"
        order_id = self.request.GET.get("token", None)
        if not order_id:
            return JsonResponse({"message": "Invalid request", "success": False}, status=400)
        paypal = PaypalClient(client_id=settings.PAYPAL_CLIENT_ID, client_secret=settings.PAYPAL_CLIENT_SECRET)
        response = paypal.capture_order(order_id=order_id)
        
        capture_id = response["purchase_units"][0]["payments"]["captures"][0]["id"]

        return JsonResponse("Payment is successfull", safe=False)
    

class PaymentCancel(generic.View):
    def get(self, *args, **kwargs):
        print(self.request.GET)
        return JsonResponse("Payment is cancelled", safe=False)
    