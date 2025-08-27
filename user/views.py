from django.contrib.auth import get_user_model

from rest_framework import status
from rest_framework import generics
from rest_framework import  parsers
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from .permissions import AccountOwner
from .serializers import (
    UserSerializer,
)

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
        photo = self.request.FILES.get("photo", None)
        user = self.request.user

        if photo:
            user.photo = photo
            user.save()

        return Response({"photo": user.get_photo()}, status=status.HTTP_201_CREATED)


class ViewUserDetails(generics.RetrieveAPIView):
    permission_classes = [permissions.IsAuthenticated, ]
    serializer_class = UserSerializer
    queryset = get_user_model().objects.all()

    def retrieve(self, request, *args, **kwargs):
        instance = self.get_object()
        serializer = self.get_serializer(instance)
        data = serializer.data
        fields_to_exclude = ("user_id", "email_address", "is_active", "is_individual", "cover_photo", "team_size", "created_at", )

        for field in fields_to_exclude:
            data.pop(field)

        return Response(data)


class Delete(APIView):
    permission_classes = [permissions.IsAuthenticated, ]

    def delete(self, *args, **kwargs):
        User = get_user_model()
        User.objects.filter(id=self.request.user.id).delete()
        return Response(status=status.HTTP_204_NO_CONTENT)
