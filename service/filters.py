import django_filters

from django.db.models import Q
from django.db.models import Avg

from .models import Service

class ServiceFilter(django_filters.FilterSet):
    category = django_filters.CharFilter(method="filter_category")
    max_price = django_filters.NumberFilter(field_name='price', lookup_expr="lte")
    min_price = django_filters.NumberFilter(field_name='price', lookup_expr="gte")
    min_time = django_filters.TimeFilter(field_name='time_from', lookup_expr='gte')
    max_time = django_filters.TimeFilter(field_name='time_to', lookup_expr='lte')
    rating = django_filters.NumberFilter(method="filter_by_rating")

    class Meta:
        model = Service
        fields = ("category", "price", "time_from", "time_to", )
    
    def filter_by_rating(self, queryset, name, value):
        queryset = queryset.annotate(avg_rating=Avg('reviews__rating'))
        return queryset.filter(
            Q(avg_rating__gte=value) | Q(avg_rating__isnull=True)
        )
    
    def filter_category(self, queryset, name, value):
        return queryset.filter(
            Q(category__title__icontains=value) |
            Q(category__slug__icontains=value)
        )
