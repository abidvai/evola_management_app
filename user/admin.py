from django.contrib import admin

from .models import User, AccountVerificationOtp, PasswordResetOtp


class UserAdmin(admin.ModelAdmin):
    list_display = ["__str__", "role", ]


admin.site.register(User, UserAdmin)
admin.site.register(AccountVerificationOtp)
admin.site.register(PasswordResetOtp)

