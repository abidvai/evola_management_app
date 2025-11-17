from decimal import Decimal
from django.db.models import Sum
from django.contrib.auth import get_user_model

from rest_framework import status
from rest_framework import generics
from rest_framework import parsers
from rest_framework import permissions
from rest_framework.response import Response

from rest_framework_simplejwt.views import (
    TokenObtainPairView
)


from core.paginations import LargeResultsSetPagination

from order.models import Order
from boosting.models import Plan
from service.models import Service
from core.models import PrivacyPolicy, Content, Subscriber, Category

from boosting.serializers import PlanSerializer
from core.serializers import (
    PrivacyPolicySerializer,
    ContentSerializer,
    SubscriberSerializer,
    CategorySerializer
)
from .serailzers import (
    AuthTokenSerializer,
    AdminUserSerializer,
    ServiceRequestSerializer,
    OrderSerializer,
    OrderDetailsSerializer,
    SellerDetailsSerializer,
    UserDetailsSerializer,
    SendEmailToUsersSerializer
)

from .utils import get_current_and_last_year_earnings


class Signin(TokenObtainPairView):
    serializer_class = AuthTokenSerializer


class Dashboard(generics.GenericAPIView):
    permission_classes = [permissions.IsAdminUser, ]

    def get(self, *args, **kwargs):
        total_orders = Order.objects.all()
        paid_orders = total_orders.filter(paid=True)
        users = get_user_model().objects.all()
        earning = paid_orders.aggregate(Sum("amount"))
        total_earning = earning['amount__sum'] if earning['amount__sum'] else Decimal(0.0)

        response = {
            "order_count": paid_orders.count(),
            "user_count": users.count(),
            "total_earning": total_earning,
            "earning_activity": {
                "total_earning": total_earning,
                "total_pending": total_orders.filter(status="Pending").count(),
                "total_cancelled": total_orders.filter(status="Cancelled").count()
            },
            "last_twelve_month_earning": get_current_and_last_year_earnings()
        }

        return Response(response, status=status.HTTP_200_OK)


class UserList(generics.ListAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = AdminUserSerializer

    def get_queryset(self):
        return get_user_model().objects.exclude(id=self.request.user.id)


class SellerDetails(generics.RetrieveAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = SellerDetailsSerializer
    queryset = get_user_model().objects.filter(role="Seller")


class UserDetails(generics.RetrieveAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = UserDetailsSerializer
    queryset = get_user_model().objects.filter(role="Buyer")


class OrderList(generics.ListAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = OrderSerializer
    # pagination_class = LargeResultsSetPagination

    def get_queryset(self):
        return Order.objects.order_by('-id')

    def list(self, request, *args, **kwargs):
        queryset = self.filter_queryset(self.get_queryset())

        page = self.paginate_queryset(queryset)
        if page is not None:
            serializer = self.get_serializer(page, many=True)
            return self.get_paginated_response(serializer.data)

        serializer = self.get_serializer(queryset, many=True)

        response = {
            "orders": serializer.data,
            "total_paid_orders": self.get_queryset().filter(paid=True).count(),
            "total_active_orders": self.get_queryset().filter(status="Active").count(),
            "total_cancelled_orders": self.get_queryset().filter(status="Cancelled").count()
        }
        return Response(response, status=status.HTTP_200_OK)


class OrderDetails(generics.RetrieveAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = OrderDetailsSerializer
    queryset = Order.objects.all()


class ServiceRequest(generics.ListAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = ServiceRequestSerializer
    queryset = Service.objects.filter(status="Pending")


class CreatePrivacyPolicy(generics.CreateAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = PrivacyPolicySerializer

    def create(self, request, *args, **kwargs):
        PrivacyPolicy.objects.all().delete()
        return super().create(request, *args, **kwargs)


class CreateContent(generics.CreateAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = ContentSerializer
    parser_classes = [parsers.FormParser, parsers.MultiPartParser, ]

    def create(self, request, *args, **kwargs):
        Content.objects.all().delete()
        return super().create(request, *args, **kwargs)


class UpdateServiceRequest(generics.UpdateAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = ServiceRequestSerializer
    queryset = Service.objects.all()

    def update(self, request, *args, **kwargs):
        return super().update(request, partial=True, *args, **kwargs)


class SubscriberList(generics.ListAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = SubscriberSerializer
    queryset = Subscriber.objects.order_by('email_address')


class SendMarketingEmails(generics.GenericAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = SendEmailToUsersSerializer

    def post(self, *args, **kwargs):
        serializer = self.get_serializer(data=self.request.data)
        serializer.is_valid(raise_exception=True)
        serializer.save()
        return Response(
            {"message": "Successful. Emails will be sent in a while"},
            status=status.HTTP_201_CREATED
        )


class CreateCategory(generics.CreateAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = CategorySerializer
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]
    queryset = Category.objects.all()


class ListCategory(generics.ListAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = CategorySerializer
    queryset = Category.objects.order_by("title")


class CreatePlan(generics.CreateAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = PlanSerializer
    queryset = Plan.objects.all()


class ListPlan(generics.ListAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = PlanSerializer
    queryset = Plan.objects.all()


class UpdatePlan(generics.UpdateAPIView):
    permission_classes = [permissions.IsAdminUser, ]
    serializer_class = PlanSerializer
    queryset = Plan.objects.all()
