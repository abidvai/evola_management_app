from django.urls import path

from .views import (
    ListService,
    CreateServiceAndItsRelatedInformation,
    UpdateServiceAndItsRelatedInformation,
    DeleteService
)

urlpatterns = [
    path("create", CreateServiceAndItsRelatedInformation.as_view(), name="create-service"),
    path("list", ListService.as_view(), name="list-service"),
    path("update/<int:pk>", UpdateServiceAndItsRelatedInformation.as_view(), name='update-service'),
    path("delete/<int:pk>", DeleteService.as_view(), name='delete-service'),
]
