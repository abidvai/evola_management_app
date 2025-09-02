from django.contrib import admin

from .models import OrderedService, OrderedAdditional, Order, Payment



class OrderAdmin(admin.ModelAdmin):
    model = Order
    list_display = [
        "__str__",
        "user",
        "seller",
        "location",
        "event_time",
        "event_date",
        "status",
    ]


admin.site.register(OrderedService)
admin.site.register(OrderedAdditional)
admin.site.register(Order, OrderAdmin)
admin.site.register(Payment)
