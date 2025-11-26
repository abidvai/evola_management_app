from datetime import timedelta

from django.conf import settings
from django.utils import timezone

from django.db import models

from service.models import Service

class Timestamp(models.Model):
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        abstract = True


class Plan(Timestamp):
    title = models.CharField(max_length=250, unique=True)
    price = models.DecimalField(max_digits=12, decimal_places=2)
    duration = models.PositiveIntegerField(help_text='Duration in days')
    description = models.TextField()
    priority_score = models.PositiveIntegerField(default=10)
    active = models.BooleanField(default=True)

    def __str__(self):
        return self.title


class BoostedService(Timestamp):
    plan = models.ForeignKey(Plan, related_name='active_boosts', on_delete=models.CASCADE)
    service = models.ForeignKey(Service, on_delete=models.CASCADE)
    start_date = models.DateTimeField(default=timezone.now)
    end_date = models.DateTimeField(null=True, blank=True)
    is_active = models.BooleanField(default=True)
    payment_method = models.CharField(max_length=150, null=True, blank=True)

    def save(self, *args, **kwargs):
        if not self.end_date:
            self.end_date = self.start_date + timedelta(days=self.plan.duration)
        return super().save(*args, **kwargs)

    def __str__(self):
        return "%s - %s" % (self.service.title, self.plan.title)


class OrderedPlan(Timestamp):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='ordered_plans', on_delete=models.CASCADE)
    plan = models.ForeignKey(Plan, related_name='ordered', on_delete=models.CASCADE)
    service = models.ForeignKey(Service, on_delete=models.CASCADE)
    order_id = models.CharField(max_length=150, db_index=True)
    status = models.CharField(default="Created")

    class Meta:
        unique_together = (
            ("user", "plan", "service", )
        )

    def __str__(self):
        return "%s - %s" % (self.service.title, self.plan.title)


class Payment(Timestamp):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='boosting_payments', on_delete=models.CASCADE)
    boosted_service = models.OneToOneField(BoostedService, related_name='payment', on_delete=models.CASCADE)
    payment_data = models.JSONField(default=dict)

    def __str__(self):
        return self.user.full_name

