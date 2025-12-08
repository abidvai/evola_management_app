from django.contrib import admin

from .models import OrderedService, OrderedAdditional, Order, Payment



class OrderAdmin(admin.ModelAdmin):
    model = Order
    list_display = [
        "__str__",
        "id",
        "seller",
        "location",
        "event_time",
        "event_date",
        "status",
    ]
    list_filter = ["status", ]


class PaymentAdmin(admin.ModelAdmin):
    list_display = ["__str__", "method"]


admin.site.register(OrderedService)
admin.site.register(OrderedAdditional)
admin.site.register(Order, OrderAdmin)
admin.site.register(Payment, PaymentAdmin)

