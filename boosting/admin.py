from django.contrib import admin

from .models import (
    Plan,
    BoostedService
)


@admin.register(Plan)
class PlanAdmin(admin.ModelAdmin):
    list_display = ["__str__", "price", "duration", "priority_score", ]


@admin.register(BoostedService)
class BoostedServiceAdmin(admin.ModelAdmin):
    list_display = ["__str__", "plan", "service", "start_date", "end_date", "is_active", ]
