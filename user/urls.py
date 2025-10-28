from django.urls import path

from .views import (
    UpdateUser,
    Retrieve,
    Update,
    UploadProfilePhoto,
    Delete,
    SaveService,
    ListSavedService,
    RemoveSavedService,
    CreateFavouriteListing,
    UserFavouriteListings,
    BookService,
    CreateCheckoutSession,
    ListOrder,
    DeletePendingOrder,
    ViewSeller,
    PaymentHistory,
)


app_name = "user"


urlpatterns = [
    path("saved-list", ListSavedService.as_view(), name='list-saved-service'),
    path("create-favourite-listing", CreateFavouriteListing.as_view(), name='create-favourite-listing'),
    path("favourite-listings", UserFavouriteListings.as_view(), name='favourite-listings'),
    path("book-service", BookService.as_view(), name="book-service"),
    path("order-history", ListOrder.as_view(), name="list-orders"),
    path("delete-pending-order/<int:pk>", DeletePendingOrder.as_view(), name='delete-pending-order'),
    path("checkout", CreateCheckoutSession.as_view(), name="checkout"),
    path("retrieve", Retrieve.as_view(), name='retrieve'),
    path("update", Update.as_view(), name='update'),
    path("payment-history", PaymentHistory.as_view(), name='payment-history'),
    path("upload-profile-photo", UploadProfilePhoto.as_view(), name='upload-profile-photo'),
    path("delete", Delete.as_view(), name='delete'),
    path("update/<int:pk>", UpdateUser.as_view(), name='update-user'),
    path("save-service", SaveService.as_view(), name='save-service'),
    path("remove-saved-service/<int:pk>", RemoveSavedService.as_view(), name='remove-saved-service'),
    path("view-seller/<int:pk>", ViewSeller.as_view(), name='view-seller'),
]
