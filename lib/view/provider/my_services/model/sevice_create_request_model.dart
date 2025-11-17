import 'dart:io';

class ServiceCreateRequest {
  final String type;
  final int category;
  final String title;
  final String description;
  final String location;
  final String placeId;
  final String latitude;
  final String longitude;
  final String timeFrom;
  final String timeTo;
  final String price;
  final File coverPhoto;
  final List<File> portfolioPhotos;
  final List<CreateAdditional>? additionals;
  final List<Benefit>? benefits;
  final File? overviewVideo;

  ServiceCreateRequest({
    required this.type,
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
    required this.coverPhoto,
    required this.portfolioPhotos,
    this.additionals,
    this.benefits,
    this.overviewVideo,
  });

  ServiceCreateRequest copyWith({
    String? type,
    int? category,
    String? title,
    String? description,
    String? location,
    String? placeId,
    String? latitude,
    String? longitude,
    String? timeFrom,
    String? timeTo,
    String? price,
    File? coverPhoto,
    List<File>? portfolioPhotos,
    List<CreateAdditional>? additionals,
    List<Benefit>? benefits,
    File? overviewVideo,
  }) {
    return ServiceCreateRequest(
      type: type ?? this.type,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      placeId: placeId ?? this.placeId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timeFrom: timeFrom ?? this.timeFrom,
      timeTo: timeTo ?? this.timeTo,
      price: price ?? this.price,
      coverPhoto: coverPhoto ?? this.coverPhoto,
      portfolioPhotos: portfolioPhotos ?? this.portfolioPhotos,
      additionals: additionals ?? this.additionals,
      benefits: benefits ?? this.benefits,
      overviewVideo: overviewVideo ?? this.overviewVideo,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "service_type" : type,
      "category": category,
      "title": title,
      "description": description,
      "location": location,
      "place_id": placeId,
      "latitude": latitude,
      "longitude": longitude,
      "time_from": timeFrom,
      "time_to": timeTo,
      "cover_photo": coverPhoto,
      "portfolio_photos": portfolioPhotos,
      "price": price,
      if (additionals != null)
        "additionals": additionals!.map((a) => a.toJson()).toList(),
      if (benefits != null)
        "benefits": benefits!.map((b) => b.toJson()).toList(),
    };
  }
}

class CreateAdditional {
  final String title;
  final String description;
  final double price;
  final File? image;

  CreateAdditional({
    required this.title,
    required this.description,
    required this.price,
    this.image,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "price": price,
    "image": image,
  };
}

class Benefit {
  final String title;
  final String description;

  Benefit({required this.title, required this.description});

  Map<String, dynamic> toJson() => {"title": title, "description": description};
}
