from django.urls import path

from .template_views import GoogleAuth, GoogleAuthCallback

from .views import (
    ListCategory,
    ListService,
    RetrieveService,
    SubsribeToSite,
    ListCategoryWiseService,
    GetPrivacyPolicy,
    GetContent,
    SearchService,
    ListBoostingPlan,
    ListBoostedService
)


urlpatterns = [
    path("category/list", ListCategory.as_view(), name='list-category'),
    path("service/list", ListService.as_view(), name='list-service'),
    path("service/boosted", ListBoostedService.as_view(), name='list-boosted'),
    path("service/details/<int:pk>", RetrieveService.as_view(), name='retreive-service'),
    path("category/wise/service", ListCategoryWiseService.as_view(), name='category-wise-service'),
    path("boosting-plan/list", ListBoostingPlan.as_view(), name='list-boosting-plan'),
    path("privacy-policy", GetPrivacyPolicy.as_view(), name='privacy-policy'),
    path("content", GetContent.as_view(), name='content'),
    path("search", SearchService.as_view(), name='search'),
    path("subscribe", SubsribeToSite.as_view(), name="subscribe-to-site"),
]

urlpatterns += [
    path("google/login/", GoogleAuth.as_view(), name='google-auth'),
    path("google/auth/callback/", GoogleAuthCallback.as_view(), name='google-callback'),
]
