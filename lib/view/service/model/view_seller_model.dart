
class ViewSellerDetailsModel {
  final int? userId;
  final String? fullName;
  final String? emailAddress;
  final String? phoneNumber;
  final String? photo;
  final String? coverPhoto;
  final bool? isActive;
  final String? role;
  final bool? isIndividual;
  final String? teamSize;
  final DateTime? createdAt;
  final String? averageRating;
  final int? reviewsCount;
  final List<Review>? reviews;
  final List<Service>? services;
  final Occupation? occupation;
  final WorkDetails? workDetails;

  ViewSellerDetailsModel({
    this.userId,
    this.fullName,
    this.emailAddress,
    this.phoneNumber,
    this.photo,
    this.coverPhoto,
    this.isActive,
    this.role,
    this.isIndividual,
    this.teamSize,
    this.createdAt,
    this.averageRating,
    this.reviewsCount,
    this.reviews,
    this.services,
    this.occupation,
    this.workDetails,
  });

  ViewSellerDetailsModel copyWith({
    int? userId,
    String? fullName,
    String? emailAddress,
    String? phoneNumber,
    String? photo,
    String? coverPhoto,
    bool? isActive,
    String? role,
    bool? isIndividual,
    String? teamSize,
    DateTime? createdAt,
    String? averageRating,
    int? reviewsCount,
    List<Review>? reviews,
    List<Service>? services,
    Occupation? occupation,
    WorkDetails? workDetails,
  }) =>
      ViewSellerDetailsModel(
        userId: userId ?? this.userId,
        fullName: fullName ?? this.fullName,
        emailAddress: emailAddress ?? this.emailAddress,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        photo: photo ?? this.photo,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        isActive: isActive ?? this.isActive,
        role: role ?? this.role,
        isIndividual: isIndividual ?? this.isIndividual,
        teamSize: teamSize ?? this.teamSize,
        createdAt: createdAt ?? this.createdAt,
        averageRating: averageRating ?? this.averageRating,
        reviewsCount: reviewsCount ?? this.reviewsCount,
        reviews: reviews ?? this.reviews,
        services: services ?? this.services,
        occupation: occupation ?? this.occupation,
        workDetails: workDetails ?? this.workDetails,
      );

  factory ViewSellerDetailsModel.fromJson(Map<String, dynamic> json) => ViewSellerDetailsModel(
    userId: json["user_id"],
    fullName: json["full_name"],
    emailAddress: json["email_address"],
    phoneNumber: json["phone_number"],
    photo: json["photo"],
    coverPhoto: json["cover_photo"],
    isActive: json["is_active"],
    role: json["role"],
    isIndividual: json["is_individual"],
    teamSize: json["team_size"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    averageRating: json["average_rating"],
    reviewsCount: json["reviews_count"],
    reviews: json["reviews"] == null ? [] : List<Review>.from(json["reviews"]!.map((x) => Review.fromJson(x))),
    services: json["services"] == null ? [] : List<Service>.from(json["services"]!.map((x) => Service.fromJson(x))),
    occupation: json["occupation"] == null ? null : Occupation.fromJson(json["occupation"]),
    workDetails: json["work_details"] == null ? null : WorkDetails.fromJson(json["work_details"]),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "full_name": fullName,
    "email_address": emailAddress,
    "phone_number": phoneNumber,
    "photo": photo,
    "cover_photo": coverPhoto,
    "is_active": isActive,
    "role": role,
    "is_individual": isIndividual,
    "team_size": teamSize,
    "created_at": createdAt?.toIso8601String(),
    "average_rating": averageRating,
    "reviews_count": reviewsCount,
    "reviews": reviews == null ? [] : List<dynamic>.from(reviews!.map((x) => x.toJson())),
    "services": services == null ? [] : List<dynamic>.from(services!.map((x) => x.toJson())),
    "occupation": occupation?.toJson(),
    "work_details": workDetails?.toJson(),
  };
}

class Occupation {
  final String? name;
  final String? description;

  Occupation({
    this.name,
    this.description,
  });

  Occupation copyWith({
    String? name,
    String? description,
  }) =>
      Occupation(
        name: name ?? this.name,
        description: description ?? this.description,
      );

  factory Occupation.fromJson(Map<String, dynamic> json) => Occupation(
    name: json["name"],
    description: json["description"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "description": description,
  };
}

class Review {
  final User? user;
  final int? service;
  final String? text;
  final int? rating;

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
    int? rating,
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

class Service {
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
  final dynamic overviewVideo;
  final String? price;
  final String? status;
  final String? serviceType;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<PortfolioPhoto>? portfolioPhotos;
  final dynamic averageRating;
  final bool savedAsFavourite;

  Service({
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

  Service copyWith({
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
    dynamic overviewVideo,
    String? price,
    String? status,
    String? serviceType,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<PortfolioPhoto>? portfolioPhotos,
    dynamic averageRating,
    bool? savedAsFavourite,
  }) =>
      Service(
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

  factory Service.fromJson(Map<String, dynamic> json) => Service(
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

class WorkDetails {
  final String? category;

  WorkDetails({
    this.category,
  });

  WorkDetails copyWith({
    String? category,
  }) =>
      WorkDetails(
        category: category ?? this.category,
      );

  factory WorkDetails.fromJson(Map<String, dynamic> json) => WorkDetails(
    category: json["category"],
  );

  Map<String, dynamic> toJson() => {
    "category": category,
  };
}
