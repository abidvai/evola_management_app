from django.urls import path

from .views import (
    CreateOccupation,
    CreateWorkDetail,
    CompleteProfile,
    ListOrder,
    UpdateOrderStatus,
    Dashboard,
    ListService,
    BoostService
)


urlpatterns = [
    path("occupation/create", CreateOccupation.as_view(), name='create-occupation'),
    path("work/create", CreateWorkDetail.as_view(), name='create-work-detail'),
    path("profile/complete", CompleteProfile.as_view(), name='complete-profile'),
    path("order/list", ListOrder.as_view(), name='list-seller-order'),
    path("order/update-status/<int:pk>", UpdateOrderStatus.as_view(), name='update-order-status'),
    path("dashboard/analytics", Dashboard.as_view(), name='dashboard'),
    path("service/list", ListService.as_view(), name='list-service'),
    path("service/boost", BoostService.as_view(), name='boost-service'),
]
