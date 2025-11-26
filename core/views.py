from django.utils import timezone
from django.db.models import Prefetch, Q, OuterRef, Subquery

from rest_framework import generics
from rest_framework import status
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response
from django_filters.rest_framework import DjangoFilterBackend

from service.filters import ServiceFilter

from service.models import Service
from boosting.models import Plan, BoostedService

from service.serializers import ServiceSerializer
from boosting.serializers import PlanSerializer, BoostedServiceSerializer

from .paginations import LargeResultsSetPagination

from .models import Category, Subscriber, PrivacyPolicy, Content
from .serializers import (
    CategorySerializer,
    ServiceDetailsSerializer,
    SubscriberSerializer,
    CategoryWithServicesSerializer,
    PrivacyPolicySerializer,
    ContentSerializer
)


class ListCategory(generics.ListAPIView):
    permission_classes  = [permissions.AllowAny, ]
    serializer_class = CategorySerializer
    queryset = Category.objects.all()


class ListService(generics.ListAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = ServiceSerializer
    filter_backends = [DjangoFilterBackend, ]
    filterset_class  = ServiceFilter

    def get_queryset(self):
        # return Service.objects.filter(status="Approved").order_by("-id")
        now = timezone.now()

        # Subquery: Find active boost for each service
        active_boost = BoostedService.objects.filter(
            service=OuterRef('pk'),
            start_date__lte=now,
            end_date__gte=now,
            is_active=True
        ).order_by('-plan__priority_score')

        queryset = (
            Service.objects.filter(status="Approved")
            .annotate(
                boost_priority=Subquery(active_boost.values('plan__priority_score')[:1]),
                boost_expires=Subquery(active_boost.values('end_date')[:1]),
            )
            .order_by('-boost_priority', '-created_at')
        )

        return queryset

class ListBoostedService(generics.ListAPIView):
    permission_classes = [permissions.AllowAny]
    serializer_class = ServiceSerializer
    filter_backends = [DjangoFilterBackend]
    filterset_class = ServiceFilter

    def get_queryset(self):
        now = timezone.now()

        # Subquery: Find active boost for each service
        active_boost = BoostedService.objects.filter(
            service=OuterRef('pk'),
            start_date__lte=now,
            end_date__gte=now,
            is_active=True
        ).order_by('-plan__priority_score')

        queryset = (
            Service.objects.filter(status="Approved")
            .annotate(
                boost_priority=Subquery(active_boost.values('plan__priority_score')[:1]),
                boost_expires=Subquery(active_boost.values('end_date')[:1]),
            )
            .order_by('-boost_priority', '-created_at')
        )

        return queryset


class RetrieveService(generics.RetrieveAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = ServiceDetailsSerializer
    queryset = Service.objects.filter(status="Approved")


class SubsribeToSite(generics.CreateAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = SubscriberSerializer
    queryset = Subscriber.objects.all()


class ListCategoryWiseService(APIView):
    permission_classes = [permissions.AllowAny, ]

    def get(self, *args, **kwargs):
        approved_services = Service.objects.filter(status="Approved")
        queryset = Category.objects.prefetch_related(
            Prefetch("services", queryset=approved_services)
        ).all()
        serializer = CategoryWithServicesSerializer(queryset, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)


class GetPrivacyPolicy(generics.GenericAPIView):
    permission_classes = [permissions.AllowAny, ]

    def get(self, *args, **kwargs):
        qs = PrivacyPolicy.objects.first()
        response = {
            "privacy_policy": PrivacyPolicySerializer(qs).data if qs else None
        }
        return Response(response, status=status.HTTP_200_OK)


class GetContent(generics.GenericAPIView):
    permission_classes = [permissions.AllowAny, ]

    def get(self, *args, **kwargs):
        qs = Content.objects.first()
        response = {
            "content": ContentSerializer(qs).data if qs else None
        }
        return Response(response, status=status.HTTP_200_OK)


class SearchService(APIView):
    permission_classes = [permissions.AllowAny, ]

    def get(self, *args, **kwargs):
        response = []
        keyword = self.request.query_params.get("keyword", None)

        if keyword:
            queryset = Service.objects.filter(
                Q(title__icontains=keyword) |
                Q(category__title__icontains=keyword)
            ).filter(status="Approved")
            response = ServiceSerializer(queryset, many=True, context={"request": self.request}).data

        return Response(response, status=status.HTTP_200_OK)


class ListBoostingPlan(generics.ListAPIView):
    permission_classes = [permissions.AllowAny, ]
    serializer_class = PlanSerializer
    queryset = Plan.objects.filter(active=True)
