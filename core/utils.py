from PIL import Image

def pop_fields(response: dict, fields: list) -> dict:
    for field in fields:
        try:
            response.pop(field)
        except Exception:
            ...
    return response


def image_dimension_is_valid(source, width, height):
    image = Image.open(source)
    print(image.width, image.height)
    return image.width <= width and image.height <= height
