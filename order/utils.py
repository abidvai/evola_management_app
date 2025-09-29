import random
import string

def generate_order_id(prefix="ORD-", length=6):
    chars = string.ascii_uppercase + string.digits
    random_part = ''.join(random.choices(chars, k=length))
    return prefix + random_part