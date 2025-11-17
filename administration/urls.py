from django.urls import path

from .views import (
    Signin,
    Dashboard,
    UserList,
    SellerDetails,
    UserDetails,
    ServiceRequest,
    OrderList,
    OrderDetails,
    CreatePrivacyPolicy,
    CreateContent,
    UpdateServiceRequest,
    SubscriberList,
    SendMarketingEmails,
    CreateCategory,
    ListCategory,
    ListPlan,
    CreatePlan,
    UpdatePlan
)

urlpatterns = [
    path("auth/sign-in", Signin.as_view(), name='admin-signin'),
    path("dashboard/analytics", Dashboard.as_view(), name='admin-dashboard'),
    path("user/list", UserList.as_view(), name='admin-user-list'),
    path("user/details/<int:pk>", UserDetails.as_view(), name='admin-user-details'),
    path("seller/details/<int:pk>", SellerDetails.as_view(), name='admin-seller-details'),
    path("order/list", OrderList.as_view(), name='admin-order-list'),
    path("order/details/<int:pk>", OrderDetails.as_view(), name='admin-order-details'),
    path("service/request", ServiceRequest.as_view(), name='admin-service-request-list'),
    path("service/request/update/<int:pk>", UpdateServiceRequest.as_view(), name='admin-service-request-update'),
    path("site/privacy-policy/create", CreatePrivacyPolicy.as_view(), name='admin-privacy-policy'),
    path("site/content/create", CreateContent.as_view(), name='admin-create-content'),
    path("subscriber/list", SubscriberList.as_view(), name='admin-subscriber-list'),
    path("marketing/send-emails", SendMarketingEmails.as_view(), name='admin-send-marketing-emails'),
    path("category/create", CreateCategory.as_view(), name='create-category'),
    path("category/list", ListCategory.as_view(), name='list-category'),
    path("boosting/plan/create", CreatePlan.as_view(), name='create-plan'),
    path("boosting/plan/list", ListPlan.as_view(), name='list-plan'),
    path("boosting/plan/update/<int:pk>", UpdatePlan.as_view(), name='update-plan'),
]
