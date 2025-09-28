from django.urls import path

from .views import (
    ListService,
    CreateServiceAndItsRelatedInformation,
    DeleteService
)

urlpatterns = [
    path("create", CreateServiceAndItsRelatedInformation.as_view(), name="create-service"),
    path("list", ListService.as_view(), name="list-service"),
    path("delete/<int:pk>", DeleteService.as_view(), name='delete-service'),
]
