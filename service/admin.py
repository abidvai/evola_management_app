from django.contrib import admin

from .models import (
    Service,
    Gallery,
    Additional,
    Benefit,
    Review,
    Saved,
    Offer,
    SaveList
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
    list_display = ["__str__", "seller", "status", "seller__email_address"]
    inlines = [GalleryTabular, AdditionalTabular, BenefitTabular, ]
    list_filter = ["status", ]


class SavedAdmin(admin.ModelAdmin):
    list_display = ["__str__", "listing__user"]


class AdditionalAdmin(admin.ModelAdmin):
    list_display = ["__str__", "service", ]


admin.site.register(Service, ServiceAdmin)
admin.site.register(Gallery, GalleryAdmin)
admin.site.register(Additional, AdditionalAdmin)
admin.site.register(Benefit)
admin.site.register(Review)
admin.site.register(SaveList)
admin.site.register(Saved, SavedAdmin)
admin.site.register(Offer)
