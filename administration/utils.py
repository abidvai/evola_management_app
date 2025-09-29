from django.db.models import Sum
from django.utils import timezone
from django.db.models.functions import TruncMonth

from collections import OrderedDict
from datetime import datetime

from order.models import Order


def get_last_n_month_earnings(months=12):
    now = timezone.now()
    current_year = now.year
    current_month = now.month

    months_list = []
    for i in range(months):
        m = current_month - (months - 1) + i
        y = current_year
        if m <= 0:
            m += 12
            y -= 1
        months_list.append(datetime(y, m, 1))

    start_date = timezone.make_aware(months_list[0])

    sub_qs = (
        Order.objects.filter(
            created_at__gte=start_date,
        )
        .annotate(month=TruncMonth('created_at'))
        .values('month')
        .annotate(total=Sum('amount'))
        .order_by('month')
    )

    earnings = OrderedDict()
    for dt in months_list:
        key = dt.strftime('%b %Y')
        earnings[key] = 0.0

    for entry in sub_qs:
        key = entry['month'].strftime('%b %Y')
        earnings[key] = round(float(entry['total']), 2)

    return earnings
