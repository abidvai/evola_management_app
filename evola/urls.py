from django.conf import settings
from django.contrib import admin
from django.urls import path, include
from django.conf.urls.static import static


api_urlpatterns = [
    path("site/", include("core.urls")),
    path("auth/", include("authentication.urls")),
    path("user/", include("user.urls")),
    path("seller/", include("seller.urls")),
    path("service/", include("service.urls")),
    path("payment/", include("payment.urls")),
    path("administration/", include("administration.urls")),
    path("webhook/", include("webhook.urls")),
    path("chat/", include("chat.urls")),
]


urlpatterns = [
    path('admin/', admin.site.urls),
    path("api/", include(api_urlpatterns))
]

urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
