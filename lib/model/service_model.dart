// To parse this JSON data, do
//
//     final modelService = modelServiceFromJson(jsonString);

import 'dart:convert';

List<ModelService> modelServiceFromJson(String str) => List<ModelService>.from(json.decode(str).map((x) => ModelService.fromJson(x)));

String modelServiceToJson(List<ModelService> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ModelService {
  final int? id;
  final Listing? listing;
  final Service? service;
  final DateTime? createdAt;
  final dynamic averageRating;

  ModelService({
    this.id,
    this.listing,
    this.service,
    this.createdAt,
    this.averageRating,
  });

  ModelService copyWith({
    int? id,
    Listing? listing,
    Service? service,
    DateTime? createdAt,
    dynamic averageRating,
  }) =>
      ModelService(
        id: id ?? this.id,
        listing: listing ?? this.listing,
        service: service ?? this.service,
        createdAt: createdAt ?? this.createdAt,
        averageRating: averageRating ?? this.averageRating,
      );

  factory ModelService.fromJson(Map<String, dynamic> json) => ModelService(
    id: json["id"],
    listing: json["listing"] == null ? null : Listing.fromJson(json["listing"]),
    service: json["service"] == null ? null : Service.fromJson(json["service"]),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    averageRating: json["average_rating"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "listing": listing?.toJson(),
    "service": service?.toJson(),
    "created_at": createdAt?.toIso8601String(),
    "average_rating": averageRating,
  };
}

class Listing {
  final int? id;
  final String? title;

  Listing({
    this.id,
    this.title,
  });

  Listing copyWith({
    int? id,
    String? title,
  }) =>
      Listing(
        id: id ?? this.id,
        title: title ?? this.title,
      );

  factory Listing.fromJson(Map<String, dynamic> json) => Listing(
    id: json["id"],
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
  };
}

class Service {
  final int? id;
  final String? title;
  final double? price;
  final String? coverPhoto;
  final Seller? seller;

  Service({
    this.id,
    this.title,
    this.price,
    this.coverPhoto,
    this.seller,
  });

  Service copyWith({
    int? id,
    String? title,
    double? price,
    String? coverPhoto,
    Seller? seller,
  }) =>
      Service(
        id: id ?? this.id,
        title: title ?? this.title,
        price: price ?? this.price,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        seller: seller ?? this.seller,
      );

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    title: json["title"],
    price: json["price"],
    coverPhoto: json["cover_photo"],
    seller: json["seller"] == null ? null : Seller.fromJson(json["seller"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "price": price,
    "cover_photo": coverPhoto,
    "seller": seller?.toJson(),
  };
}

class Seller {
  final String? fullName;
  final String? photo;

  Seller({
    this.fullName,
    this.photo,
  });

  Seller copyWith({
    String? fullName,
    String? photo,
  }) =>
      Seller(
        fullName: fullName ?? this.fullName,
        photo: photo ?? this.photo,
      );

  factory Seller.fromJson(Map<String, dynamic> json) => Seller(
    fullName: json["full_name"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "photo": photo,
  };
}
