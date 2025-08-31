from django.contrib import admin

from .models import OrderedService, OrderedAdditional, Order, Payment


admin.site.register(OrderedService)
admin.site.register(OrderedAdditional)
admin.site.register(Order)
admin.site.register(Payment)
