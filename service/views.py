from django.shortcuts import get_object_or_404

from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.status import HTTP_403_FORBIDDEN
from rest_framework.views import APIView
from rest_framework.response import Response

from user.permissions import IsSeller, IsServiceOwner


from .models import (
    Service,
    Gallery,
    Additional,
    Benefit
)
from .serializers import (
    ServiceSerializer,
    CreateServiceSerializer,
    UpdateServiceSerializer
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


class UpdateServiceAndItsRelatedInformation(generics.GenericAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = UpdateServiceSerializer

    def post(self, *args, **kwargs):
        service = get_object_or_404(Service, id=self.kwargs.get("pk"))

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
    serializer_class = ServiceSerializer

    def get_queryset(self):
        return Service.objects.filter(seller=self.request.user)


class DeleteService(generics.DestroyAPIView):
    permission_classes = [IsSeller, IsServiceOwner, ]
    queryset = Service.objects.all()
