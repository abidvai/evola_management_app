from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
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
    GallerySerializer,
    AdditionalSerializer,
    BenefitSerializer,
    CreateServiceSerializer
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


class ListService(generics.ListAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = ServiceSerializer

    def get_queryset(self):
        return Service.objects.filter(seller=self.request.user)


class DeleteService(generics.DestroyAPIView):
    permission_classes = [IsSeller, IsServiceOwner, ]
    queryset = Service.objects.all()
