class ServiceCreateRequest {
  final int category;
  final String title;
  final String description;
  final String location;
  final String placeId;
  final double latitude;
  final double longitude;
  final String timeFrom;
  final String timeTo;
  final double price;
  final String? coverPhoto;
  final List<String>? portfolioPhotos;
  final List<Additional>? additionals;
  final List<Benefit>? benefits;
  final String? overviewVideo;

  ServiceCreateRequest({
    required this.category,
    required this.title,
    required this.description,
    required this.location,
    required this.placeId,
    required this.latitude,
    required this.longitude,
    required this.timeFrom,
    required this.timeTo,
    required this.price,
    this.coverPhoto,
    this.portfolioPhotos,
    this.additionals,
    this.benefits,
    this.overviewVideo,
  });

  Map<String, dynamic> toJson() {
    return {
      "category": category,
      "title": title,
      "description": description,
      "location": location,
      "place_id": placeId,
      "latitude": latitude,
      "longitude": longitude,
      "time_from": timeFrom,
      "time_to": timeTo,
      "price": price,
      if (additionals != null)
        "additionals": additionals!.map((a) => a.toJson()).toList(),
      if (benefits != null)
        "benefits": benefits!.map((b) => b.toJson()).toList(),
    };
  }
}

class Additional {
  final String title;
  final String description;
  final double price;
  final String? image; // file path or base64

  Additional({
    required this.title,
    required this.description,
    required this.price,
    this.image,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "price": price,
  };
}

class Benefit {
  final String title;
  final String description;

  Benefit({required this.title, required this.description});

  Map<String, dynamic> toJson() => {"title": title, "description": description};
}
