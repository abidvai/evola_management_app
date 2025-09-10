from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from user.permissions import IsSeller
from .permissions import IsServiceOwner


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

class CreateService(generics.CreateAPIView):
    permission_classes = [IsSeller, ]
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]
    serializer_class = ServiceSerializer
    queryset = Service.objects.all()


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


class CreateAddtional(generics.CreateAPIView):
    permission_classes = [IsSeller, IsServiceOwner,  ]
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]
    serializer_class = AdditionalSerializer
    queryset = Additional.objects.all()


class ListServiceAdditional(generics.ListAPIView):
    permission_classes = [IsSeller, IsServiceOwner,  ]
    serializer_class = AdditionalSerializer
    
    def get_queryset(self):
        return Additional.objects.filter(service__id=self.kwargs.get("service_id"))


class CreateBenefit(generics.CreateAPIView):
    permission_classes = [IsSeller, IsServiceOwner,  ]
    serializer_class = BenefitSerializer
    queryset = Benefit.objects.all()


class ListServiceBenefit(generics.ListAPIView):
    permission_classes = [IsSeller, IsServiceOwner,  ]
    serializer_class = BenefitSerializer
    
    def get_queryset(self):
        return Benefit.objects.filter(service__id=self.kwargs.get("service_id"))
