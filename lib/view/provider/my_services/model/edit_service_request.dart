

import 'dart:convert';
import 'dart:io';

class EditServiceRequest {
  int? category;
  String? title;
  String? description;
  String? location;
  String? placeId;
  double? latitude;
  double? longitude;
  String? timeFrom;
  String? timeTo;
  File? coverPhoto;
  String? price;
  String? status;
  List<EditAdditional>? additionals;
  List<Benefit>? benefits;
  List<String>? deletedPortfolioPhotosIds;

  EditServiceRequest({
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
    this.price,
    this.status,
    this.additionals,
    this.benefits,
    this.deletedPortfolioPhotosIds,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['category'] = category.toString();
    data['title'] = title;
    data['description'] = description;
    data['location'] = location;
    data['place_id'] = placeId;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['time_from'] = timeFrom;
    data['time_to'] = timeTo;
    data['cover_photo'] = coverPhoto;
    data['price'] = price;
    data['status'] = status;

    if (additionals != null) {
      for (int i = 0; i < additionals!.length; i++) {
        data['additionals[$i].id'] = additionals![i].id.toString();
        data['additionals[$i].title'] = additionals![i].title;
        data['additionals[$i].description'] = additionals![i].description;
        data['additionals[$i].price'] = additionals![i].price.toString();
        data['additionals[$i].image'] = additionals![i].image;
      }
    }

    if (benefits != null) {
      for (int i = 0; i < benefits!.length; i++) {
        data['benefits[$i].id'] = benefits![i].id.toString();
        data['benefits[$i].title'] = benefits![i].title;
        data['benefits[$i].description'] = benefits![i].description;
      }
    }

    if (deletedPortfolioPhotosIds != null) {
      for (int i = 0; i < deletedPortfolioPhotosIds!.length; i++) {
        data['deleted_portfolio_photos_ids[$i]'] =
        deletedPortfolioPhotosIds![i];
      }
    }

    return data;
  }

  static EditServiceRequest fromJson(Map<String, dynamic> json) {
    return EditServiceRequest(
      category: int.tryParse(json['category'] ?? '0'),
      title: json['title'],
      description: json['description'],
      location: json['location'],
      placeId: json['place_id'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      timeFrom: json['time_from'],
      timeTo: json['time_to'],
      price: json['price'],
      coverPhoto: json['cover_photo'],
      status: json['status'],
      additionals: (json['additionals'] as List?)
          ?.map((e) => EditAdditional.fromJson(e))
          .toList(),
      benefits: (json['benefits'] as List?)
          ?.map((e) => Benefit.fromJson(e))
          .toList(),
      deletedPortfolioPhotosIds:
      (json['deleted_portfolio_photos_ids'] as List?)?.cast<String>(),
    );
  }
}

class EditAdditional {
  int? id;
  String? title;
  String? description;
  int? price;
  File? image;

  EditAdditional({this.id, this.title, this.description, this.price, this.image});

  factory EditAdditional.fromJson(Map<String, dynamic> json) => EditAdditional(
    id: int.tryParse(json['id'].toString()),
    title: json['title'],
    description: json['description'],
    price: int.tryParse(json['price'].toString()),
    image: json['image'],
  );

  Map<String, dynamic> toJson() => {
    'id': id.toString(),
    'title': title,
    'description': description,
    'price': price.toString(),
    'image': image,
  };
}

class Benefit {
  int? id;
  String? title;
  String? description;

  Benefit({this.id, this.title, this.description});

  factory Benefit.fromJson(Map<String, dynamic> json) => Benefit(
    id: int.tryParse(json['id'].toString()),
    title: json['title'],
    description: json['description'],
  );

  Map<String, dynamic> toJson() => {
    'id': id.toString(),
    'title': title,
    'description': description,
  };
}
