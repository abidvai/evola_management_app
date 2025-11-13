from rest_framework.permissions import BasePermission


class AccountOwner(BasePermission):
    def has_object_permission(self, request, view, obj):
        return bool(request.user.is_authenticated and request.user.pk == obj.pk)


class IsSeller(BasePermission):
    def has_permission(self, request, view):
        return bool(request.user.is_authenticated and request.user.role == "Seller")


class MenuPermission(BasePermission):
    def has_permission(self, request, view):
        ...

    def has_object_permission(self, request, view, obj):
        ...


class IsOrderReceiver(BasePermission):
    message = "You are not the receiver of this order"

    def has_object_permission(self, request, view, obj):
        return bool(request.user.is_authenticated and obj.seller.pk == request.user.pk)


class IsServiceOwner(BasePermission):
    message = "You are not the owner of the service"

    def has_object_permission(self, request, view, obj):
        return bool(request.user.is_authenticated and obj.seller.pk == request.user.pk)
