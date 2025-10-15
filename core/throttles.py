from rest_framework.exceptions import Throttled
from rest_framework.throttling import SimpleRateThrottle


class CustomThrottled(Throttled):
    default_detail = "Too many requests. Please slow down"
    default_code = "throttled"


class SignupRateThrottle(SimpleRateThrottle):
    scope = "signup"

    def get_cache_key(self, request, view):
        return self.get_ident(request)

    def throttle_failure(self):
        raise CustomThrottled(detail="Too many signup requests. Please slow down", wait=self.wait())


class LoginRateThrottle(SimpleRateThrottle):
    scope = "login"

    def get_cache_key(self, request, view):
        return self.get_ident(request)

    def throttle_failure(self):
        raise CustomThrottled(detail="Too many login requests. Please slow down", wait=self.wait())
