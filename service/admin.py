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


class GalleryAdmin(admin.ModelAdmin):
    list_display = ["service", "__str__"]


class AdditionalTabular(admin.StackedInline):
    model = Additional
    extra = 3


class BenefitTabular(admin.StackedInline):
    model = Benefit
    extra = 3


class ServiceAdmin(admin.ModelAdmin):
    list_display = ["__str__", "seller", ]
    inlines = [GalleryTabular, AdditionalTabular, BenefitTabular, ]



admin.site.register(Service, ServiceAdmin)
admin.site.register(Gallery, GalleryAdmin)
admin.site.register(Additional)
admin.site.register(Benefit)
admin.site.register(Review)
admin.site.register(Saved)
admin.site.register(Offer)
