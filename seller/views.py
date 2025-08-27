from rest_framework import status
from rest_framework import parsers
from rest_framework import generics
from rest_framework import permissions
from rest_framework.response import Response

from user.permissions import IsSeller

from .models import (
    Occupation,
    WorkDetail,
    Certification
)
from .serilalizers import (
    OccupationSerializer,
    WorkDetailSerializer,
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
        print(attachments)

        for attachment in attachments:
            try:
                Certification.objects.create(work=work, attachment=attachment)
            except Exception:
                ...

        return Response(serializer.data, status=status.HTTP_201_CREATED)



