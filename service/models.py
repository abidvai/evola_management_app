from django.db import models
from django.conf import settings

from core.models import Timestamp, Category


class Service(Timestamp):
    seller = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='services', on_delete=models.CASCADE)
    category = models.ForeignKey(Category, related_name='services', on_delete=models.CASCADE)
    title = models.CharField(max_length=250)
    description = models.TextField()
    location = models.CharField(max_length=250)
    time_from = models.TimeField()
    time_to = models.TimeField()
    cover_photo = models.ImageField(upload_to="servic_covers")
    price = models.DecimalField(max_digits=12, decimal_places=2)
    publish = models.BooleanField(default=True)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return self.title


class Gallery(models.Model):
    service = models.ForeignKey(Service, related_name='gallery', on_delete=models.CASCADE)
    image = models.ImageField(upload_to="service_gallery_photos")

    def __str__(self):
        return self.image.url


class Additional(Timestamp):
    service = models.ForeignKey(Service, related_name='additionals', on_delete=models.CASCADE)
    title = models.CharField(max_length=250)
    description = models.TextField()
    image = models.ImageField(upload_to='service_additional_photos')
    price = models.DecimalField(max_digits=12, decimal_places=2)

    class Meta:
        ordering = ("-created_at", )

    def __str__(self):
        return self.title
    

class Benefit(Timestamp):
    service = models.ForeignKey(Service, related_name='benefits', on_delete=models.CASCADE)
    title = models.CharField(max_length=250)
    description = models.TextField()

    class Meta:
        ordering = ("-created_at", )

    def __str__(self):
        return self.title
