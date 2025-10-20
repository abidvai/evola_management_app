from django.conf import settings
from django.utils.html import strip_tags
from django.core.mail import  EmailMultiAlternatives

from celery import shared_task


@shared_task
def send_bulk_emails(subject, body, email_addresses):
    text_content = strip_tags(body)
    for email in email_addresses:
        msg = EmailMultiAlternatives(
            subject,
            text_content,
            settings.DEFAULT_FROM_EMAIL,
            [email]
        )
        msg.attach_alternative(body, "text/html")
        msg.send(fail_silently=True)

