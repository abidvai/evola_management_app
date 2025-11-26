from django.db import models
from django.conf import settings

from .managers import ServiceManager

from core.models import Timestamp, Category


class Service(Timestamp):
    STATUS = (
        ("Pending", "Pending"),
        ("Approved", "Approved"),
        ("Suspended", "Suspended"),
        ("Declined", "Declined"),
        ("Deleted", "Deleted")
    )
    TYPES = (
        ("Service", "Service"),
        ("Event", "Event")
    )
    seller = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='services', on_delete=models.CASCADE)
    category = models.ForeignKey(Category, related_name='services', on_delete=models.CASCADE)
    title = models.CharField(max_length=250)
    description = models.TextField()
    location = models.CharField(max_length=250)
    place_id = models.CharField(max_length=50)
    latitude = models.FloatField()
    longitude = models.FloatField()
    time_from = models.TimeField()
    time_to = models.TimeField()
    cover_photo = models.ImageField(upload_to="service_covers")
    # Not optimised, overview_video must be uploaded to cloud or handled/stored separately (:
    overview_video = models.FileField(
        null=True, blank=True,
        upload_to="service_video",
        help_text="Not optimised, overview_video must be uploaded to cloud or handled/stored separately (:"
    )
    price = models.DecimalField(max_digits=12, decimal_places=2)
    status = models.CharField(max_length=15, choices=STATUS, default="Pending")
    service_type = models.CharField(max_length=15, choices=TYPES, default="Service")


    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return self.title
    
    @property
    def video_url(self):
        url = None
        if self.overview_video:
            url = settings.DOMAIN + self.overview_video.url
        return url
    
    def get_cover_photo(self):
        return settings.DOMAIN + self.cover_photo.url
    
    @property
    def average_rating(self):
        total = self.reviews.all().aggregate(models.Avg("rating"))
        rating_avg = total['rating__avg'] if total['rating__avg'] is not None else 0.0
        return rating_avg
    

class Gallery(models.Model):
    service = models.ForeignKey(Service, related_name='gallery', on_delete=models.CASCADE)
    image = models.ImageField(upload_to="service_gallery_photos")

    def __str__(self):
        return self.image.url
    
    def get_image(self):
        url = settings.DOMAIN + self.image.url
        return url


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
    
    def get_image(self):
        return settings.DOMAIN + self.image.url
    

class Benefit(Timestamp):
    service = models.ForeignKey(Service, related_name='benefits', on_delete=models.CASCADE)
    title = models.CharField(max_length=250)
    description = models.TextField()

    class Meta:
        ordering = ("-created_at", )

    def __str__(self):
        return self.title


class Review(models.Model):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='reviews', on_delete=models.CASCADE)
    service = models.ForeignKey(Service, related_name='reviews', on_delete=models.CASCADE)
    text = models.TextField()
    rating = models.IntegerField()

    def __str__(self):
        return self.user.full_name


class SaveList(Timestamp):
    user = models.ForeignKey(settings.AUTH_USER_MODEL, related_name='save_lists', on_delete=models.CASCADE)
    title = models.CharField(max_length=250)

    class Meta:
        ordering = ['title']

    def __str__(self):
        return self.title

    def get_saved_items(self):
        return self.items.all()


class Saved(models.Model):
    listing = models.ForeignKey(
        SaveList,
        related_name='items',
        on_delete=models.CASCADE
    )
    service = models.ForeignKey(Service, on_delete=models.CASCADE)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.service.title


class Offer(Timestamp):
    STATUS = (
        ("Pending", "Pending"),
        ("Accepted", "Accepted"),
        ("Declined", "Declined"),
        ("Withdrawn", "Withdrawn"),
        ("Active", "Active"),
        ("Completed", "Completed")
    )
    service = models.ForeignKey(Service, related_name='offers', on_delete=models.CASCADE)
    receiver = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        related_name='received_offers',
        on_delete=models.CASCADE
    )
    description = models.TextField()
    location = models.CharField(max_length=250)
    event_time = models.TimeField()
    event_date = models.DateField()
    price = models.DecimalField(max_digits=12, decimal_places=2)
    status = models.CharField(max_length=15, choices=STATUS, default="Pending")

    class Meta:
        ordering = ['-id']

    def __str__(self):
        return self.service.title
