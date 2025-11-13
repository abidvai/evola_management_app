import json
import requests
from base64 import b64encode

from django.conf import settings


class PaypalClient:
    def __init__(self, client_id, client_secret):
        self.client_id = client_id
        self.client_secret = client_secret

    def get_access_token(self):
        auth = b64encode(f"{self.client_id}:{self.client_secret}".encode()).decode()
        headers = {
            "Authorization": f"Basic {auth}",
            "Content-Type": "application/x-www-form-urlencoded"
        }
        data = {
            "grant_type": "client_credentials"
        }

        url = f"{settings.PAYPAL_BASE_URL}/v1/oauth2/token"
        response = requests.post(url, headers=headers, data=data)
        response.raise_for_status()
        return response.json()["access_token"]

    def create_order(self, total_amount: float, currency_code="USD", **kwargs) -> tuple:
        access_token = self.get_access_token()
        payload = {
            "intent": "CAPTURE",
            "purchase_units": [{
                "amount": {
                    "currency_code": currency_code,
                    "value": f"{total_amount:2f}"
                }
            }],
            "application_context": {
                "brand_name": "Evola",
                "return_url": settings.PAYPAL_SUCCESS_URL,
                "cancel_url": settings.PAYPAL_CANCEL_URL,
                "user_action": "PAY_NOW"
            }
        }

        # payload = {
        #     "intent": "CAPTURE",
        #     "purchase_units": [{
        #         "items": line_items,
        #         "amount": {
        #             "currency_code": currency_code,
        #             "value": f"{total_amount:2f}",
        #             # "value": f"2.00",
        #             "breakdown": {
        #                 "discount": {
        #                     "currency_code": "USD",
        #                     "value": "1.00"
        #                 },
        #                 "item_total": {
        #                     "currency_code": "USD",
        #                     "value": f"{total_amount:2f}"
        #                     # "value": f"3.00"
        #                 }
        #             },
        #         }
        #     }],
        #     "application_context": {
        #         "brand_name": "Evola",
        #         "return_url": settings.PAYPAL_SUCCESS_URL,
        #         "cancel_url": settings.PAYPAL_CANCEL_URL,
        #         "user_action": "PAY_NOW"
        #     }
        # }

        headers = {
            "Content-Type": "application/json",
            "Authorization": f"Bearer {access_token}"
        }

        url = f"{settings.PAYPAL_BASE_URL}/v2/checkout/orders"
        response = requests.post(url, json=payload, headers=headers)
        print("paypal response", response.json())
        response.raise_for_status()
        data = response.json()

        # Extract approval link
        for link in data["links"]:
            if link["rel"] == "approve":
                return (data['id'], link["href"])

        return (False, False)

    def capture_order(self, order_id: str):
        access_token = self.get_access_token()
        url = f"{settings.PAYPAL_BASE_URL}/v2/checkout/orders/{order_id}/capture"
        headers = {
            "Content-Type": "application/json",
            "Authorization": f"Bearer {access_token}"
        }
        response = requests.post(url, headers=headers)
        response.raise_for_status()
        return response.json()

    def validate_paypal_webhook(self, headers, body):
        access_token = self.get_access_token()
        verify_url = f"{settings.PAYPAL_BASE_URL}/v1/notifications/verify-webhook-signature"

        transmission_id = headers.get("Paypal-Transmission-Id")
        transmission_time = headers.get("Paypal-Transmission-Time")
        cert_url = headers.get("Paypal-Cert-Url")
        auth_algo = headers.get("Paypal-Auth-Algo")
        transmission_sig = headers.get("Paypal-Transmission-Sig")
        webhook_id = settings.PAYPAL_WEBHOOK_ID

        payload = {
            "auth_algo": auth_algo,
            "cert_url": cert_url,
            "transmission_id": transmission_id,
            "transmission_sig": transmission_sig,
            "transmission_time": transmission_time,
            "webhook_id": webhook_id,
            "webhook_event": json.loads(body.decode())
        }

        headers = {
            "Content-Type": "application/json",
            "Authorization": f"Bearer {access_token}"
        }

        res = requests.post(verify_url, headers=headers, json=payload)
        result = res.json()
        return result.get("verification_status") == "SUCCESS"