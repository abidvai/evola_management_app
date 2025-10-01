import uuid
from django.db import models
from django.conf import settings
from datetime import timedelta
from django.utils import timezone
from django.contrib.auth.models import AbstractBaseUser, PermissionsMixin

from core.models import Timestamp

from .managers import  UserManager


class OtpCode(models.Model):
    code = models.CharField(max_length=6)
    used = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    expired_at = models.DateTimeField(blank=True, null=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        abstract = True


class CommonField(AbstractBaseUser, Timestamp):
    full_name = models.CharField(max_length=150)
    email_address = models.EmailField(max_length=150, unique=True)
    phone_number = models.CharField(max_length=15, null=True, blank=True)
    is_active = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)
    is_staff = models.BooleanField(default=False)
    photo = models.ImageField(null=True, blank=True, upload_to="user_images")
    
    class Meta:
        abstract = True


class Other(models.Model):
    ROLES = (
        ("Buyer", "Buyer"),
        ("Seller", "Seller"),
        ("Admin", "Admin")
    )
    cover_photo = models.ImageField(null=True, blank=True, upload_to="user_covers", help_text="Only for seller")
    role = models.CharField(max_length=15, choices=list(ROLES), default="Buyer")
    is_individual = models.BooleanField(default=True, help_text="Only for seller")
    team_size = models.CharField(max_length=10, help_text="Only for seller", null=True, blank=True)
    profile_is_complete = models.BooleanField(default=False)
    is_online = models.BooleanField(default=False)

    class Meta:
        abstract = True

    def get_cover_photo(self):
        photo = None
        if self.cover_photo:
            photo = f"{settings.DOMAIN}{self.cover_photo.url}"
        return photo


class User(CommonField, Other, PermissionsMixin, Timestamp):

    objects = UserManager()

    USERNAME_FIELD = "email_address"
    REQUIRED_FIELDS = ["full_name", ]
    
    class Meta:
        ordering = ["-id"]

    def __str__(self):
        return self.full_name

    def get_photo(self):
        photo = None
        if self.photo:
            photo = f"{settings.DOMAIN}{self.photo.url}"
        return photo


class AccountVerificationOtp(OtpCode):
    user = models.OneToOneField(User, related_name='otp', on_delete=models.CASCADE)

    def __str__(self):
        return f"{self.user.full_name} - {self.code}"

    def save(self, *args, **kwargs):
        if not self.used:
            expiry_seconds = getattr(settings, 'OTP_EXPIRY_SECONDS', 60 * 15)
            self.expired_at = timezone.now() + timedelta(seconds=expiry_seconds)
        return super().save(*args, **kwargs)


class PasswordResetOtp(OtpCode):
    user = models.ForeignKey(User, related_name='verification_codes', on_delete=models.CASCADE)
    secret_key = models.UUIDField(default=uuid.uuid4, editable=False)

    def __str__(self):
        return f"{self.user.full_name} - {self.code}"

    def save(self, *args, **kwargs):
        expiry_seconds = getattr(settings, 'OTP_EXPIRY_SECONDS', 60 * 15)
        self.expired_at = timezone.now() + timedelta(seconds=expiry_seconds)
        return super().save(*args, **kwargs)
