from django.urls import path

from .views import (
    CreateOccupation,
    CreateWorkDetail,
)


urlpatterns = [
    path("occupation/create/", CreateOccupation.as_view(), name='create-occupation'),
    path("work/create/", CreateWorkDetail.as_view(), name='create-work-detail'),
]
