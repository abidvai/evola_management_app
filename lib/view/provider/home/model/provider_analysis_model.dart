
class ProviderAnalyticsModel {
  final int? userId;
  final String? fullName;
  final String? emailAddress;
  final String? photo;
  final String? coverPhoto;
  final String? role;
  final int? totalBookings;
  final int? thisMonthBookings;
  final double? totalIncome;
  final double? thisMonthIncome;
  final int? totalServices;
  final int? totalCompleted;
  final List<ServiceList>? serviceList;
  final List<ServiceAndActiveOrder>? serviceAndActiveOrders;

  ProviderAnalyticsModel({
    this.userId,
    this.fullName,
    this.emailAddress,
    this.photo,
    this.coverPhoto,
    this.role,
    this.totalBookings,
    this.thisMonthBookings,
    this.totalIncome,
    this.thisMonthIncome,
    this.totalServices,
    this.totalCompleted,
    this.serviceList,
    this.serviceAndActiveOrders,
  });

  ProviderAnalyticsModel copyWith({
    int? userId,
    String? fullName,
    String? emailAddress,
    String? photo,
    String? coverPhoto,
    String? role,
    int? totalBookings,
    int? thisMonthBookings,
    double? totalIncome,
    double? thisMonthIncome,
    int? totalServices,
    int? totalCompleted,
    List<ServiceList>? serviceList,
    List<ServiceAndActiveOrder>? serviceAndActiveOrders,
  }) =>
      ProviderAnalyticsModel(
        userId: userId ?? this.userId,
        fullName: fullName ?? this.fullName,
        emailAddress: emailAddress ?? this.emailAddress,
        photo: photo ?? this.photo,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        role: role ?? this.role,
        totalBookings: totalBookings ?? this.totalBookings,
        thisMonthBookings: thisMonthBookings ?? this.thisMonthBookings,
        totalIncome: totalIncome ?? this.totalIncome,
        thisMonthIncome: thisMonthIncome ?? this.thisMonthIncome,
        totalServices: totalServices ?? this.totalServices,
        totalCompleted: totalCompleted ?? this.totalCompleted,
        serviceList: serviceList ?? this.serviceList,
        serviceAndActiveOrders: serviceAndActiveOrders ?? this.serviceAndActiveOrders,
      );

  factory ProviderAnalyticsModel.fromJson(Map<String, dynamic> json) => ProviderAnalyticsModel(
    userId: json["user_id"],
    fullName: json["full_name"],
    emailAddress: json["email_address"],
    photo: json["photo"],
    coverPhoto: json["cover_photo"],
    role: json["role"],
    totalBookings: json["total_bookings"],
    thisMonthBookings: json["this_month_bookings"],
    totalIncome: (json["total_income"] as num).toDouble(),
    thisMonthIncome: (json["this_month_income"] as num).toDouble(),
    totalServices: json["total_services"],
    totalCompleted: json["total_completed"],
    serviceList: json["service_list"] == null ? [] : List<ServiceList>.from(json["service_list"]!.map((x) => ServiceList.fromJson(x))),
    serviceAndActiveOrders: json["service_and_active_orders"] == null ? [] : List<ServiceAndActiveOrder>.from(json["service_and_active_orders"]!.map((x) => ServiceAndActiveOrder.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "full_name": fullName,
    "email_address": emailAddress,
    "photo": photo,
    "cover_photo": coverPhoto,
    "role": role,
    "total_bookings": totalBookings,
    "this_month_bookings": thisMonthBookings,
    "total_income": totalIncome,
    "this_month_income": thisMonthIncome,
    "total_services": totalServices,
    "total_completed": totalCompleted,
    "service_list": serviceList == null ? [] : List<dynamic>.from(serviceList!.map((x) => x.toJson())),
    "service_and_active_orders": serviceAndActiveOrders == null ? [] : List<dynamic>.from(serviceAndActiveOrders!.map((x) => x.toJson())),
  };
}

class ServiceAndActiveOrder {
  final String? title;
  final String? coverPhoto;
  final int? totalOrders;

  ServiceAndActiveOrder({
    this.title,
    this.coverPhoto,
    this.totalOrders,
  });

  ServiceAndActiveOrder copyWith({
    String? title,
    String? coverPhoto,
    int? totalOrders,
  }) =>
      ServiceAndActiveOrder(
        title: title ?? this.title,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        totalOrders: totalOrders ?? this.totalOrders,
      );

  factory ServiceAndActiveOrder.fromJson(Map<String, dynamic> json) => ServiceAndActiveOrder(
    title: json["title"],
    coverPhoto: json["cover_photo"],
    totalOrders: json["total_orders"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "cover_photo": coverPhoto,
    "total_orders": totalOrders,
  };
}

class ServiceList {
  final int? id;
  final int? seller;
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
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<PortfolioPhoto>? portfolioPhotos;
  final dynamic averageRating;
  final int? completeOrders;

  ServiceList({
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
    this.completeOrders,
  });

  ServiceList copyWith({
    int? id,
    int? seller,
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
    DateTime? createdAt,
    DateTime? updatedAt,
    List<PortfolioPhoto>? portfolioPhotos,
    int? averageRating,
    int? completeOrders,
  }) =>
      ServiceList(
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
        completeOrders: completeOrders ?? this.completeOrders,
      );

  factory ServiceList.fromJson(Map<String, dynamic> json) => ServiceList(
    id: json["id"],
    seller: json["seller"],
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
    completeOrders: json["complete_orders"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "seller": seller,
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
    "complete_orders": completeOrders,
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
