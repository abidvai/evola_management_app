from django.db import models
from django.utils.text import slugify


class Timestamp(models.Model):
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        abstract = True


class Category(Timestamp):
    title = models.CharField(max_length=150, unique=True)
    slug = models.SlugField(blank=True)
    logo = models.ImageField(upload_to="category_logos")

    def save(self, **kwargs):
        self.slug = slugify(self.title)
        super().save(**kwargs)

    def __str__(self):
        return self.title
        

class Content(Timestamp):
    banner = models.ImageField(upload_to="content_banners")
    media = models.FileField(upload_to="content_media")
    description = models.TextField()

    def __str__(self):
        return str(self.description)[:100]
    

class PrivacyPolicy(Timestamp):
    title = models.CharField(max_length=250)
    description = models.TextField()

    def __str__(self):
        return self.title


class Settings(Timestamp):
    terms_and_conditions = models.TextField()

    def __str__(self):
        return str(self.terms_and_conditions)


class Subscriber(models.Model):
    email_address = models.EmailField(max_length=150, unique=True)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.email_address
