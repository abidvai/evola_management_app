from rest_framework.permissions import BasePermission


class DoesBelongToInbox(BasePermission):
    def has_object_permission(self, request, view, obj):
        return bool(request.user.is_authenticated and request.user in obj.members.all())
