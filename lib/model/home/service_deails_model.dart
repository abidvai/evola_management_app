
class ServicesDetailsModel {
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
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<PortfolioPhoto>? portfolioPhotos;
  final dynamic averageRating;
  final bool? savedAsFavourite;
  final List<dynamic>? additionals;
  final List<dynamic>? benefits;
  final List<Review>? reviews;

  ServicesDetailsModel({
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
    this.createdAt,
    this.updatedAt,
    this.portfolioPhotos,
    this.averageRating,
    this.savedAsFavourite,
    this.additionals,
    this.benefits,
    this.reviews,
  });

  ServicesDetailsModel copyWith({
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
    DateTime? createdAt,
    DateTime? updatedAt,
    List<PortfolioPhoto>? portfolioPhotos,
    dynamic averageRating,
    bool? savedAsFavourite,
    List<dynamic>? additionals,
    List<dynamic>? benefits,
    List<Review>? reviews,
  }) =>
      ServicesDetailsModel(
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
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        portfolioPhotos: portfolioPhotos ?? this.portfolioPhotos,
        averageRating: averageRating ?? this.averageRating,
        savedAsFavourite: savedAsFavourite ?? this.savedAsFavourite,
        additionals: additionals ?? this.additionals,
        benefits: benefits ?? this.benefits,
        reviews: reviews ?? this.reviews,
      );

  factory ServicesDetailsModel.fromJson(Map<String, dynamic> json) => ServicesDetailsModel(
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
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    portfolioPhotos: json["portfolio_photos"] == null ? [] : List<PortfolioPhoto>.from(json["portfolio_photos"]!.map((x) => PortfolioPhoto.fromJson(x))),
    averageRating: json["average_rating"],
    savedAsFavourite: json["saved_as_favourite"],
    additionals: json["additionals"] == null ? [] : List<dynamic>.from(json["additionals"]!.map((x) => x)),
    benefits: json["benefits"] == null ? [] : List<dynamic>.from(json["benefits"]!.map((x) => x)),
    reviews: json["reviews"] == null ? [] : List<Review>.from(json["reviews"]!.map((x) => Review.fromJson(x))),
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
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "portfolio_photos": portfolioPhotos == null ? [] : List<dynamic>.from(portfolioPhotos!.map((x) => x.toJson())),
    "average_rating": averageRating,
    "saved_as_favourite": savedAsFavourite,
    "additionals": additionals == null ? [] : List<dynamic>.from(additionals!.map((x) => x)),
    "benefits": benefits == null ? [] : List<dynamic>.from(benefits!.map((x) => x)),
    "reviews": reviews == null ? [] : List<dynamic>.from(reviews!.map((x) => x.toJson())),
  };
}

class Category {
  final String? title;
  final String? slug;

  Category({
    this.title,
    this.slug,
  });

  Category copyWith({
    String? title,
    String? slug,
  }) =>
      Category(
        title: title ?? this.title,
        slug: slug ?? this.slug,
      );

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    title: json["title"],
    slug: json["slug"],
  );

  Map<String, dynamic> toJson() => {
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

class Review {
  final User? user;
  final int? service;
  final String? text;
  final double? rating;

  Review({
    this.user,
    this.service,
    this.text,
    this.rating,
  });

  Review copyWith({
    User? user,
    int? service,
    String? text,
    double? rating,
  }) =>
      Review(
        user: user ?? this.user,
        service: service ?? this.service,
        text: text ?? this.text,
        rating: rating ?? this.rating,
      );

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    service: json["service"],
    text: json["text"],
    rating: json["rating"],
  );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "service": service,
    "text": text,
    "rating": rating,
  };
}

class User {
  final String? fullName;
  final String? role;
  final String? photo;

  User({
    this.fullName,
    this.role,
    this.photo,
  });

  User copyWith({
    String? fullName,
    String? role,
    String? photo,
  }) =>
      User(
        fullName: fullName ?? this.fullName,
        role: role ?? this.role,
        photo: photo ?? this.photo,
      );

  factory User.fromJson(Map<String, dynamic> json) => User(
    fullName: json["full_name"],
    role: json["role"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "role": role,
    "photo": photo,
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
