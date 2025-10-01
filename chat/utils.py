import hashlib

def generate_conversation_id(user_id1, user_id2):
    sorted_ids = sorted([str(user_id1), str(user_id2)])
    raw_string = '|'.join(sorted_ids)
    hash_object = hashlib.sha256(raw_string.encode('utf-8'))
    return hash_object.hexdigest()
