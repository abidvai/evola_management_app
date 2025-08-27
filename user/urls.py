from django.urls import path

from .views import (
    UpdateUser,
    Retrieve,
    Update,
    UploadProfilePhoto,
    ViewUserDetails,
    Delete
)


app_name = "user"


urlpatterns = [
    path("update/<int:pk>/", UpdateUser.as_view(), name='update-user'),
    path("retrieve/", Retrieve.as_view(), name='retrieve'),
    path("update/", Update.as_view(), name='update'),
    path("upload-profile-photo/", UploadProfilePhoto.as_view(), name='upload-profile-photo'),
    path("view-user-details/<int:pk>/", ViewUserDetails.as_view(), name='view-user-details'),
    path("delete/", Delete.as_view(), name='delete'),
]
