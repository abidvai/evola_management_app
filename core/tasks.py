from celery import shared_task

from django.core.mail import send_mail
from django.contrib.auth import get_user_model


User = get_user_model()


@shared_task
def send_email(data: dict) -> None:
    send_mail(
        **data,
        fail_silently=True,
    )
