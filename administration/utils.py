from datetime import datetime

from django.db.models import Sum
from django.utils import timezone
from django.db.models.functions import TruncMonth

from order.models import Order


def get_current_and_last_year_earnings():
    now = timezone.now()
    current_year = now.year
    last_year = current_year - 1

    # Prepare start dates for the full last year and current year
    start_date = timezone.make_aware(datetime(last_year, 1, 1))
    end_date = timezone.make_aware(datetime(current_year, 12, 31, 23, 59, 59))

    # Query orders between Jan last year and Dec current year
    qs = (
        Order.objects.filter(created_at__gte=start_date, created_at__lte=end_date)
        .annotate(month=TruncMonth('created_at'))
        .values('month')
        .annotate(total=Sum('amount'))
    )

    # Dictionaries to hold sums for each year-month
    earnings_by_year_month = {}

    for entry in qs:
        dt = entry['month']
        year = dt.year
        month = dt.month
        earnings_by_year_month[(year, month)] = round(float(entry['total']), 2)

    monthly_data = []
    months_names = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec']

    for month_num in range(1, 13):
        primary = earnings_by_year_month.get((current_year, month_num), 0.0)
        secondary = earnings_by_year_month.get((last_year, month_num), 0.0)

        monthly_data.append({
            'month': months_names[month_num - 1],
            'This Year': primary,
            'Last Year': secondary,
        })

    return monthly_data
