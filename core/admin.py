from django.contrib import admin

from .models import Category, Content, PrivacyPolicy, Settings, Subscriber 

admin.site.register(Category)
admin.site.register(Content)
admin.site.register(PrivacyPolicy)
admin.site.register(Settings)
admin.site.register(Subscriber)

