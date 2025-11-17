from datetime import datetime, timedelta
from django.db.models import Count, Q, Sum
from django.utils.timezone import make_aware
from django.contrib.auth import get_user_model

from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from core.utils import pop_fields

from user.serializers import UserSerializer
from boosting.serializers import BoostedServiceSerializer, BoostingCheckoutSerializer

from order.models import Order
from service.models import Service

from user.permissions import IsSeller, IsOrderReceiver

from .models import (
    Occupation,
    WorkDetail,
    Certification
)
from .serilalizers import (
    OccupationSerializer,
    WorkDetailSerializer,
    CompleteProfileSerializer,
    ReceivedOrderSerializer,
    SellerServiceSerializer
)


class CreateOccupation(generics.CreateAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = OccupationSerializer
    queryset = Occupation.objects.all()


class CreateWorkDetail(generics.CreateAPIView):
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, ]
    permission_classes = [IsSeller, ]
    serializer_class = WorkDetailSerializer
    queryset = WorkDetail.objects.all()

    def create(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        work = serializer.save()
        attachments = request.FILES.getlist("attachments", [])

        for attachment in attachments:
            try:
                Certification.objects.create(work=work, attachment=attachment)
            except Exception:
                ...

        return Response(serializer.data, status=status.HTTP_201_CREATED)


class CompleteProfile(APIView):
    permission_classes = [IsSeller, ]
    parser_classes = [parsers.MultiPartParser, parsers.FormParser, parsers.JSONParser]

    def post(self, *args, **kwargs):
        serializer = CompleteProfileSerializer(data=self.request.data, context={"request": self.request})
        serializer.is_valid(raise_exception=True)
        response = serializer.save()
        user = get_user_model().objects.get(id=self.request.user.id)
        user.profile_is_complete = True
        user.save()
        return Response(response, status=status.HTTP_201_CREATED)
    

class ListOrder(generics.ListAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = ReceivedOrderSerializer

    def get_queryset(self):
        return Order.objects.filter(seller=self.request.user).order_by('-id')


class UpdateOrderStatus(generics.UpdateAPIView):
    permission_classes = [IsSeller, IsOrderReceiver, ]
    serializer_class = ReceivedOrderSerializer
    queryset = Order.objects.all()

    def update(self, request, *args, **kwargs):
        order_status = request.data.get("status", None)

        if not  order_status:
            return Response({"status": "The field is required."}, status=status.HTTP_400_BAD_REQUEST)

        instance = self.get_object()
        serializer = self.get_serializer(instance, data=request.data, partial=True)
        serializer.is_valid(raise_exception=True)
        self.perform_update(serializer)

        if getattr(instance, '_prefetched_objects_cache', None):
            # If 'prefetch_related' has been applied to a queryset, we need to
            # forcibly invalidate the prefetch cache on the instance.
            instance._prefetched_objects_cache = {}

        return Response(
            {
                "id": serializer.data.get("id"),
                "status": serializer.data.get("status"),
                "success": True,
                "message": "Status updated"
            },
            status=status.HTTP_200_OK
        )


class RetrieveProfile(generics.GenericAPIView):
    permission_classes = [IsSeller, ]


class Dashboard(APIView):
    permission_classes = [IsSeller, ]

    def get(self, *args, **kwargs):
        user = get_user_model().objects.get(id=self.request.user.id)
        user_serializer = UserSerializer(user)

        bookings = Order.objects.filter(seller=user)
        income_sum = bookings.filter(paid=True, status="Completed").aggregate(Sum("amount"))

        today = datetime.today() - timedelta(days=90)
        first_day_of_this_month = make_aware(datetime(today.year, today.month, 1))
        this_month_bookings = bookings.filter(created_at__gte=first_day_of_this_month)
        this_month_income_sum = this_month_bookings.filter(paid=True, status="Completed").aggregate(Sum("amount"))

        services = Service.objects.filter(seller=user)
        services_with_order_counts = services.annotate(
            total_orders=Count('ordered__order', filter=Q(ordered__order__status='Active'))
        )
        services_with_orders = services_with_order_counts.filter(total_orders__gt=0)[:5]

        service_and_orders = [
            {
                "title": s.title,
                "cover_photo": s.get_cover_photo(),
                "total_orders": s.total_orders
            }
            for s in services_with_orders
        ]

        response = user_serializer.data
        response.update({
            "total_bookings": bookings.count(),
            "this_month_bookings": this_month_bookings.count(),
            "total_income": income_sum["amount__sum"] or 0,
            "this_month_income": this_month_income_sum["amount__sum"] or 0,
            "total_services": services.count(),
            "total_completed": bookings.filter(status="Completed").count(),
            "service_list": SellerServiceSerializer(services[:4], many=True).data,
            "service_and_active_orders": service_and_orders,
        })
        fields_to_exclude = (
            "phone_number",
            "is_active",
            "is_individual",
            "team_size",
            "created_at",
        )
        response = pop_fields(response, fields_to_exclude)
        return Response(response, status=status.HTTP_200_OK)


class ListService(generics.ListAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = SellerServiceSerializer

    def get_queryset(self):
        return Service.objects.filter(seller=self.request.user)


class BoostService(generics.CreateAPIView):
    permission_classes = [IsSeller, ]
    serializer_class = BoostingCheckoutSerializer

    def create(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        checkout_url = serializer.save()
        return Response({"checkout_url": checkout_url}, status=status.HTTP_201_CREATED)
