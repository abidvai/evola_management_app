import hashlib

def generate_conversation_id(user_id1, user_id2):
    sorted_ids = sorted([str(user_id1), str(user_id2)])
    raw_string = '|'.join(sorted_ids)
    # | is important to prevent collision
    # For example, user_id1 = 123, user_id2 = 456 returns 123456
    # Now, user_id1 = 12, user_id2 = 3456 returns 123456 as well
    # But if we use | between them, they become 123|456 and 12|3456 respectively
    # Thus creating different hash preventing collision
    hash_object = hashlib.sha256(raw_string.encode('utf-8'))
    return hash_object.hexdigest()
