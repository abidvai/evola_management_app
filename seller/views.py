from django.contrib.auth import get_user_model

from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from user.permissions import IsSeller

from order.models import Order

from .models import (
    Occupation,
    WorkDetail,
    Certification
)
from .serilalizers import (
    OccupationSerializer,
    WorkDetailSerializer,
    CompleteProfileSerializer,
    ReceivedOrderSerializer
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
        return Order.objects.filter(seller=self.request.user)
