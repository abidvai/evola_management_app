from django.db.models import Prefetch
from django.shortcuts import get_object_or_404

from rest_framework import generics
from rest_framework import status
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response
from django_filters.rest_framework import DjangoFilterBackend

from service.filters import ServiceFilter

from service.models import Service
from service.serializers import ServiceSerializer

from .paginations import LargeResultsSetPagination

from .models import Category, Subscriber
from .serializers import (
    CategorySerializer,
    ServiceDetailsSerializer,
    SubscriberSerializer,
    CategoryWithServicesSerializer
)


class ListCategory(generics.ListAPIView):
    permission_classes  = [permissions.AllowAny, ]
    serializer_class = CategorySerializer
    queryset = Category.objects.all()


class ListService(generics.ListAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = ServiceSerializer
    queryset = Service.objects.order_by("-id")
    filter_backends = [DjangoFilterBackend, ]
    filterset_class  = ServiceFilter
    pagination_class = LargeResultsSetPagination


class RetreiveService(generics.RetrieveAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = ServiceDetailsSerializer
    queryset = Service.objects.all()


class SubsribeToSite(generics.CreateAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = SubscriberSerializer
    queryset = Subscriber.objects.all()


class ListCategoryWiseService(APIView):
    permission_classes = [permissions.AllowAny, ]

    def get(self, *args, **kwargs):
        queryset = Category.objects.prefetch_related("services").all()
        serializer = CategoryWithServicesSerializer(queryset, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)
