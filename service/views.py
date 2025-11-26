import json
from django.shortcuts import get_object_or_404

from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework.views import APIView
from rest_framework.response import Response

from user.permissions import IsSeller, IsServiceOwner
from seller.serilalizers import SellerServiceSerializer, SellerServiceDetailsSerializer

from .models import (
    Service
)
from .serializers import (
    CreateServiceSerializer,
    UpdateServiceSerializer,
    CreateServiceSerializerFlutter
)


# Seller Api
class CreateServiceAndItsRelatedInformation(APIView):
    permission_classes = [IsSeller, ]
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]

    def post(self, *args, **kwargs):
        serializer = CreateServiceSerializer(data=self.request.data, context={"request": self.request})
        serializer.is_valid(raise_exception=True)
        serializer.save()
        return Response(serializer.data, status=status.HTTP_201_CREATED)


class FlutterCreateServiceAndItsRelatedInformation(APIView):
    permission_classes = [IsSeller, ]
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]

    def post(self, *args, **kwargs):
        serializer = CreateServiceSerializerFlutter(data=self.request.data, context={"request": self.request})
        serializer.is_valid(raise_exception=True)
        serializer.save()
        return Response(serializer.data, status=status.HTTP_201_CREATED)


class UpdateServiceAndItsRelatedInformation(generics.GenericAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = UpdateServiceSerializer

    def put(self, *args, **kwargs):
        service = get_object_or_404(Service, id=self.kwargs.get("pk"))

        if service.status in ["Deleted", "Pending"]:
            return Response({"message": "You don't have permission to perform this action"}, status=status.HTTP_400_BAD_REQUEST)

        if service.seller.pk != self.request.user.pk:
            return Response(
                {"message": "You don't have permission to update this service"},
                status=status.HTTP_403_FORBIDDEN
            )

        serializer = UpdateServiceSerializer(
            data=self.request.data,
            context={"service": service, "request": self.request}
        )
        serializer.is_valid(raise_exception=True)
        serializer.save()
        return Response(serializer.data, status=status.HTTP_200_OK)


class ListService(generics.ListAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = SellerServiceSerializer

    def get_queryset(self):
        return Service.objects.filter(seller=self.request.user).exclude(status="Deleted")


class DeleteService(generics.DestroyAPIView):
    permission_classes = [IsSeller, IsServiceOwner, ]
    queryset = Service.objects.all()

    def destroy(self, request, *args, **kwargs):
        instance = self.get_object()
        instance.status = "Deleted"
        instance.save(update_fields=['status'])
        return Response(status=status.HTTP_204_NO_CONTENT)


class RetrieveService(generics.RetrieveAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = SellerServiceDetailsSerializer

    def get_queryset(self):
        return Service.objects.filter(seller=self.request.user)
