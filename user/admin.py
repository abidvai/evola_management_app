from django.contrib import admin

from .models import User, AccountVerificationOtp, PasswordResetOtp


admin.site.register(User)
admin.site.register(AccountVerificationOtp)
admin.site.register(PasswordResetOtp)


