from rest_framework.permissions import BasePermission
from rest_framework.permissions import BasePermission
from rest_framework.exceptions import NotFound, ValidationError

from .models import Service


class IsServiceOwner(BasePermission):

    def has_permission(self, request, view):
        if request.method == 'POST':
            service_id = request.data.get('service')
            if not service_id:
                raise ValidationError({"service": "This field is required."})

            try:
                service = Service.objects.get(id=service_id)
            except Service.DoesNotExist:
                raise NotFound("Service not found.")

            if service.seller != request.user:
                raise ValidationError({"service": "You are not the owner of this service."})

        return True
