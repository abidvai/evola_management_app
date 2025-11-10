from django.urls import path

from .views import (
    ListService,
    CreateServiceAndItsRelatedInformation,
    UpdateServiceAndItsRelatedInformation,
    DeleteService,
    RetrieveService
)

urlpatterns = [
    path("create", CreateServiceAndItsRelatedInformation.as_view(), name="create-service"),
    path("list", ListService.as_view(), name="list-service"),
    path("update/<int:pk>", UpdateServiceAndItsRelatedInformation.as_view(), name='update-service'),
    path("delete/<int:pk>", DeleteService.as_view(), name='delete-service'),
    path("retrieve/<int:pk>", RetrieveService.as_view(), name='retrieve-service'),
]
