from django.conf import settings
from django.views import generic
from django.urls import reverse_lazy


class GoogleAuth(generic.TemplateView):
    template_name = "google-auth.html"

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        context['client_id'] = settings.GOOGLE_CLIENT_ID
        context['client_secret'] = settings.GOOGLE_CLIENT_SECRET
        context['redirect_uri'] = reverse_lazy("google-callback")
        return context
    

class GoogleAuthCallback(generic.TemplateView):
    template_name = "callback.html"


