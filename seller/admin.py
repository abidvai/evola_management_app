from django.contrib import admin

from .models import Occupation, WorkDetail, Certification, Ledger


admin.site.register(Occupation)
admin.site.register(WorkDetail)
admin.site.register(Certification)
admin.site.register(Ledger)
