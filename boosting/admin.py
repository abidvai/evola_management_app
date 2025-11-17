from django.contrib import admin

from .models import (
    Plan,
    BoostedService,
    OrderedPlan,
    Payment
)


@admin.register(Plan)
class PlanAdmin(admin.ModelAdmin):
    list_display = ["__str__", "price", "duration", "priority_score", ]


@admin.register(BoostedService)
class BoostedServiceAdmin(admin.ModelAdmin):
    list_display = ["__str__", "plan", "service", "start_date", "end_date", "is_active", ]


@admin.register(OrderedPlan)
class OrderedPlanAdmin(admin.ModelAdmin):
    list_display = ["__str__"]


@admin.register(Payment)
class PaymentAdmin(admin.ModelAdmin):
    list_display = ["__str__"]
