
class ServicesModel {
  final int? id;
  final Seller? seller;
  final Category? category;
  final String? title;
  final String? description;
  final String? location;
  final String? placeId;
  final double? latitude;
  final double? longitude;
  final String? timeFrom;
  final String? timeTo;
  final String? coverPhoto;
  final String? overviewVideo;
  final String? price;
  final String? status;
  final String? serviceType;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<PortfolioPhoto>? portfolioPhotos;
  final dynamic averageRating;
  final bool savedAsFavourite;

  ServicesModel({
    this.id,
    this.seller,
    this.category,
    this.title,
    this.description,
    this.location,
    this.placeId,
    this.latitude,
    this.longitude,
    this.timeFrom,
    this.timeTo,
    this.coverPhoto,
    this.overviewVideo,
    this.price,
    this.status,
    this.serviceType,
    this.createdAt,
    this.updatedAt,
    this.portfolioPhotos,
    this.averageRating,
    required this.savedAsFavourite,
  });

  ServicesModel copyWith({
    int? id,
    Seller? seller,
    Category? category,
    String? title,
    String? description,
    String? location,
    String? placeId,
    double? latitude,
    double? longitude,
    String? timeFrom,
    String? timeTo,
    String? coverPhoto,
    String? overviewVideo,
    String? price,
    String? status,
    String? serviceType,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<PortfolioPhoto>? portfolioPhotos,
    dynamic averageRating,
    bool? savedAsFavourite,
  }) =>
      ServicesModel(
        id: id ?? this.id,
        seller: seller ?? this.seller,
        category: category ?? this.category,
        title: title ?? this.title,
        description: description ?? this.description,
        location: location ?? this.location,
        placeId: placeId ?? this.placeId,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        timeFrom: timeFrom ?? this.timeFrom,
        timeTo: timeTo ?? this.timeTo,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        overviewVideo: overviewVideo ?? this.overviewVideo,
        price: price ?? this.price,
        status: status ?? this.status,
        serviceType: serviceType ?? this.serviceType,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        portfolioPhotos: portfolioPhotos ?? this.portfolioPhotos,
        averageRating: averageRating ?? this.averageRating,
        savedAsFavourite: savedAsFavourite ?? this.savedAsFavourite,
      );

  factory ServicesModel.fromJson(Map<String, dynamic> json) => ServicesModel(
    id: json["id"],
    seller: json["seller"] == null ? null : Seller.fromJson(json["seller"]),
    category: json["category"] == null ? null : Category.fromJson(json["category"]),
    title: json["title"],
    description: json["description"],
    location: json["location"],
    placeId: json["place_id"],
    latitude: json["latitude"]?.toDouble(),
    longitude: json["longitude"]?.toDouble(),
    timeFrom: json["time_from"],
    timeTo: json["time_to"],
    coverPhoto: json["cover_photo"],
    overviewVideo: json["overview_video"],
    price: json["price"],
    status: json["status"],
    serviceType: json["service_type"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    portfolioPhotos: json["portfolio_photos"] == null ? [] : List<PortfolioPhoto>.from(json["portfolio_photos"]!.map((x) => PortfolioPhoto.fromJson(x))),
    averageRating: json["average_rating"],
    savedAsFavourite: json["saved_as_favourite"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "seller": seller?.toJson(),
    "category": category?.toJson(),
    "title": title,
    "description": description,
    "location": location,
    "place_id": placeId,
    "latitude": latitude,
    "longitude": longitude,
    "time_from": timeFrom,
    "time_to": timeTo,
    "cover_photo": coverPhoto,
    "overview_video": overviewVideo,
    "price": price,
    "status": status,
    "service_type": serviceType,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "portfolio_photos": portfolioPhotos == null ? [] : List<dynamic>.from(portfolioPhotos!.map((x) => x.toJson())),
    "average_rating": averageRating,
    "saved_as_favourite": savedAsFavourite,
  };
}

class Category {
  final int? id;
  final String? title;
  final String? slug;

  Category({
    this.id,
    this.title,
    this.slug,
  });

  Category copyWith({
    int? id,
    String? title,
    String? slug,
  }) =>
      Category(
        id: id ?? this.id,
        title: title ?? this.title,
        slug: slug ?? this.slug,
      );

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    title: json["title"],
    slug: json["slug"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "slug": slug,
  };
}

class PortfolioPhoto {
  final int? id;
  final String? image;

  PortfolioPhoto({
    this.id,
    this.image,
  });

  PortfolioPhoto copyWith({
    int? id,
    String? image,
  }) =>
      PortfolioPhoto(
        id: id ?? this.id,
        image: image ?? this.image,
      );

  factory PortfolioPhoto.fromJson(Map<String, dynamic> json) => PortfolioPhoto(
    id: json["id"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
  };
}

class Seller {
  final int? id;
  final String? fullName;
  final String? photo;

  Seller({
    this.id,
    this.fullName,
    this.photo,
  });

  Seller copyWith({
    int? id,
    String? fullName,
    String? photo,
  }) =>
      Seller(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        photo: photo ?? this.photo,
      );

  factory Seller.fromJson(Map<String, dynamic> json) => Seller(
    id: json["id"],
    fullName: json["full_name"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": fullName,
    "photo": photo,
  };
}
