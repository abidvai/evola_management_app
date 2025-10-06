from django.db import models
from django.conf import settings

from core.models import Timestamp, Category


class Occupation(Timestamp):
    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        related_name='occupation',
        on_delete=models.CASCADE
    )
    name = models.CharField(max_length=250)
    description = models.TextField()

    def __str__(self):
        return self.user.full_name


class WorkDetail(Timestamp):
    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        related_name='work_detail',
        on_delete=models.CASCADE
    )
    category = models.ForeignKey(Category, on_delete=models.CASCADE)
    experience = models.CharField(max_length=50, help_text='4 Years of Experience')

    def __str__(self):
        return self.user.full_name


class Certification(Timestamp):
    work = models.ForeignKey(WorkDetail, related_name='certifications', on_delete=models.CASCADE)
    attachment = models.FileField(upload_to="seller_certifications")

    def __str__(self):
        return self.work.user.full_name
    

class Ledger(models.Model):
    user = models.OneToOneField(settings.AUTH_USER_MODEL, related_name='ledger', on_delete=models.CASCADE)
    balance = models.DecimalField(max_digits=12, decimal_places=2)

    def __str__(self):
        return f"{self.user.full_name} - {self.balance}"