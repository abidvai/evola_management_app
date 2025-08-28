from django.contrib import admin

from .models import (
    Service,
    Gallery,
    Additional,
    Benefit
)


admin.site.register(Service)
admin.site.register(Gallery)
admin.site.register(Additional)
admin.site.register(Benefit)
