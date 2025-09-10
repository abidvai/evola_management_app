from django.urls import path

from .views import (
    CreateService,
    CreateAddtional,
    CreateBenefit,
    ListService,
    ListServiceAdditional,
    ListServiceBenefit,
    CreateServiceAndItsRelatedInformation
)

urlpatterns = [
    path("create", CreateServiceAndItsRelatedInformation.as_view(), name="create-service"),
    path("list", ListService.as_view(), name="list-service"),
    path("additional/create", CreateAddtional.as_view(), name='create-additional'),
    path("additional/list/<int:service_id>", ListServiceAdditional.as_view(), name='list-additional'),
    path("benefit/create", CreateBenefit.as_view(), name="create-benefit"),
    path("benefit/list/<int:service_id>", ListServiceBenefit.as_view(), name="list-benefit"),
]
