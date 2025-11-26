from django.shortcuts import get_object_or_404
from django.contrib.auth import get_user_model

from rest_framework import status
from rest_framework import generics
from rest_framework import  parsers
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from core.utils import pop_fields
from core.serializers import SellerDetailsSerializer
from core.paginations import StandardResultsSetPagination

from service.models import Saved, Service, SaveList
from service.serializers import (
    SavedServiceSerializer,
    AddToFavouriteSerializer,
    SaveListSerializer
)

from order.models import Order, OrderedAdditional
from order.serializers import CheckoutSerializer, OrderSerializer, BookingSerializer

from .permissions import AccountOwner
from .serializers import (
    UserSerializer,
    ImageUploadSerializer
)

# Account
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
        serializer = ImageUploadSerializer(data=self.request.data)
        serializer.is_valid(raise_exception=True)
        user = self.request.user
        user.photo = self.request.FILES.get("photo")
        user.save()

        return Response({"photo": user.get_photo()}, status=status.HTTP_201_CREATED)


class Delete(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def delete(self, *args, **kwargs):
        User = get_user_model()
        User.objects.filter(id=self.request.user.id).delete()
        return Response(status=status.HTTP_204_NO_CONTENT)


class PaymentHistory(generics.ListAPIView):
    serializer_class = [permissions.IsAuthenticated, ]
    serializer_class = OrderSerializer

    def get_queryset(self):
        return Order.objects.filter(user=self.request.user, paid=True)


# Service
class SaveService(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        serializer = AddToFavouriteSerializer(data=self.request.data)
        serializer.is_valid(raise_exception=True)
        listing, _ = SaveList.objects.get_or_create(
            title=serializer.data['list_title'],
            user=self.request.user
        )
        saved_service, _ = Saved.objects.get_or_create(listing=listing, service=Service.objects.get(id=serializer.data['service_id']))
        serializer = SavedServiceSerializer(saved_service)
        return Response(serializer.data, status=status.HTTP_201_CREATED)


class ListSavedService(generics.ListAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SavedServiceSerializer
    
    def get_queryset(self):
        queryset = Saved.objects.filter(listing__user=self.request.user)
        return queryset


class RemoveSavedService(generics.DestroyAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SavedServiceSerializer

    def get_queryset(self):
        return Saved.objects.filter(listing__user=self.request.user)


class CreateFavouriteListing(generics.CreateAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SaveListSerializer
    queryset = SaveList.objects.all()


class UserFavouriteListings(generics.ListAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SaveListSerializer

    def get_queryset(self):
        return self.request.user.save_lists.all()


# Order
class BookService(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        serializer = BookingSerializer(data=self.request.data, context={"request": self.request, "user": self.request.user})
        serializer.is_valid(raise_exception=True)
        order = serializer.save()
        serializer = OrderSerializer(order)
        return Response(serializer.data, status=status.HTTP_201_CREATED)


class CreateCheckoutSession(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def post(self, *args, **kwargs):
        serializer = CheckoutSerializer(data=self.request.data, context={"request": self.request})
        serializer.is_valid(raise_exception=True)
        response = serializer.save()
        return Response(response, status=status.HTTP_201_CREATED)
    

class ListOrder(generics.ListAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = OrderSerializer
    # pagination_class = StandardResultsSetPagination

    def get_queryset(self):
        return Order.objects.filter(user=self.request.user).order_by('-id')


class DeletePendingOrder(generics.DestroyAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = OrderSerializer

    def get_queryset(self):
        return Order.objects.filter(user=self.request.user)

    def destroy(self, request, *args, **kwargs):
        instance = self.get_object()
        ordered_service = instance.service
        additionals = instance.additionals.all()

        additionals.delete()
        self.perform_destroy(instance)
        ordered_service.delete()

        return Response(status=status.HTTP_204_NO_CONTENT)


# Profile
class ViewSeller(generics.RetrieveAPIView):
    # permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = SellerDetailsSerializer
    queryset = get_user_model().objects.all()
