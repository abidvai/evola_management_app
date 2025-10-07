from celery import shared_task

from django.utils.timezone import now
from django.utils.html import strip_tags
from django.contrib.auth import get_user_model
from django.template.loader import render_to_string
from django.core.mail import EmailMultiAlternatives

User = get_user_model()


@shared_task
def send_email(email_data: dict) -> None:
    html_content = render_to_string(email_data.get("template_name"), {
        'name': email_data.get("name"),
        'otp': email_data.get("otp"),
        "duration": email_data.get("duration"),
        'logo_url': email_data.get("logo_url"),
        'website_url': email_data.get("website_url"),
        'year': now().year,
    })
    text_content = strip_tags(html_content)

    msg = EmailMultiAlternatives(
        email_data.get("subject"),
        text_content,
        email_data.get("from_email"),
        [email_data.get("to_email")]
    )
    msg.attach_alternative(html_content, "text/html")
    msg.send(fail_silently=False)
