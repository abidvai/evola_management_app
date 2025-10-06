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


class GalleryTabular(admin.StackedInline):
    model = Gallery
    extra = 4


class ServiceAdmin(admin.ModelAdmin):
    list_display = ["__str__", "seller", ]
    inlines = [GalleryTabular, ]


admin.site.register(Service, ServiceAdmin)
admin.site.register(Gallery)
admin.site.register(Additional)
admin.site.register(Benefit)
admin.site.register(Review)
admin.site.register(Saved)
admin.site.register(Offer)
