from django.urls import path

from .views import (
    ListService,
    DeleteService,
    RetrieveService,
    CreateServiceAndItsRelatedInformation,
    FlutterCreateServiceAndItsRelatedInformation,
    UpdateServiceAndItsRelatedInformation,
)

urlpatterns = [
    path("create", CreateServiceAndItsRelatedInformation.as_view(), name="create-service"),
    path("create/v2", FlutterCreateServiceAndItsRelatedInformation.as_view(), name="create-service-v2"),
    path("list", ListService.as_view(), name="list-service"),
    path("update/<int:pk>", UpdateServiceAndItsRelatedInformation.as_view(), name='update-service'),
    path("delete/<int:pk>", DeleteService.as_view(), name='delete-service'),
    path("retrieve/<int:pk>", RetrieveService.as_view(), name='retrieve-service'),
]
