from rest_framework import generics
from rest_framework import status
from rest_framework import permissions
from rest_framework.views import APIView
from rest_framework.response import Response

from .models import Category
from .serializers import CategorySerializer


class ListCategory(generics.ListAPIView):
    permission_classes  = [permissions.AllowAny, ]
    serializer_class = CategorySerializer
    queryset = Category.objects.all()
