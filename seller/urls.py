from django.urls import path

from .views import (
    CreateOccupation,
    CreateWorkDetail,
    CompleteProfile,
    ListOrder
)


urlpatterns = [
    path("occupation/create", CreateOccupation.as_view(), name='create-occupation'),
    path("work/create", CreateWorkDetail.as_view(), name='create-work-detail'),
    path("profile/complete", CompleteProfile.as_view(), name='complete-profile'),
    path("order/list", ListOrder.as_view(), name='list-seller-order'),
]
