from rest_framework.response import Response
from rest_framework.exceptions import Throttled
from rest_framework.views import exception_handler
from rest_framework.exceptions import ValidationError


def custom_exception_handler(exc, context):
    response = exception_handler(exc, context)

    if isinstance(exc, Throttled):
        print(exc.wait)
        custom_response_data = {
            'error': 'Too many requests',
            'message': str(exc.detail),
            'retry_after_seconds': exc.wait,
        }
        return Response(custom_response_data, status=429)

    if response is not None:
        if 'detail' in response.data:
            response.data['message'] = response.data.pop('detail')
        if 'non_field_errors' in response.data:
            response.data['message'] = response.data.pop('non_field_errors')

    if response is not None and isinstance(exc, ValidationError):
        flat_errors = {}
        for key, value in response.data.items():
            if isinstance(value, list) and len(value) >= 1:
                flat_errors[key] = " ".join(value)
            else:
                flat_errors[key] = value
        response.data = flat_errors

    return response
