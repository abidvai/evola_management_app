from django.urls import path

from .template_views import GoogleAuth, GoogleAuthCallback

from .views import (
    ListCategory
)


urlpatterns = [
   path("categories/", ListCategory.as_view(), name='list-category'),
]

urlpatterns += [
    path("google/login/", GoogleAuth.as_view(), name='google-auth'),
    path("google/auth/callback/", GoogleAuthCallback.as_view(), name='google-callback'),
]