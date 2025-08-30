from typing import List
from django.db import models


class OrderedService:
    service: int
    price: float


class OrderedAdditional:
    additional: int
    price: float


class Payment:
    ...


class Order:
    service: OrderedService
    additionals: List[OrderedAdditional]
    event_time: str
    event_date: str
    location: str
    payment: Payment
