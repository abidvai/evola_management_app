def pop_fields(response: dict, fields: list) -> dict:
    for field in fields:
        try:
            response.pop(field)
        except Exception:
            ...
    return response
