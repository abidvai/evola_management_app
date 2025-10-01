from django.contrib import admin

from .models import (
    Service,
    Gallery,
    Additional,
    Benefit,
    Review,
    Saved,
    Offer
)


admin.site.register(Service)
admin.site.register(Gallery)
admin.site.register(Additional)
admin.site.register(Benefit)
admin.site.register(Review)
admin.site.register(Saved)
admin.site.register(Offer)
