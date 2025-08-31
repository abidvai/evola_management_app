from django.urls import path

from .views import (
    UpdateUser,
    Retrieve,
    Update,
    UploadProfilePhoto,
    ViewUserDetails,
    Delete,
    SaveService,
    ListSavedService,
    RemoveSavedService,
    CreateCheckoutSession,
    PaymentSuccess,
    PaymentCancel
)


app_name = "user"


urlpatterns = [
    path("update/<int:pk>/", UpdateUser.as_view(), name='update-user'),
    path("retrieve/", Retrieve.as_view(), name='retrieve'),
    path("update/", Update.as_view(), name='update'),
    path("upload-profile-photo/", UploadProfilePhoto.as_view(), name='upload-profile-photo'),
    path("view-user-details/<int:pk>/", ViewUserDetails.as_view(), name='view-user-details'),
    path("delete/", Delete.as_view(), name='delete'),
    path("save-service/<int:service_id>/", SaveService.as_view(), name='save-service'),
    path("saved/remove/<int:pk>/", RemoveSavedService.as_view(), name='remove-saved-service'),
    path("saved/list/", ListSavedService.as_view(), name='list-saved-service'),
    path("checkout/", CreateCheckoutSession.as_view(), name="checkout"),
    path("payment/success/", PaymentSuccess.as_view(), name='payment-success'),
    path("payment/cancel/", PaymentCancel.as_view(), name='payment-cancel'),
]
