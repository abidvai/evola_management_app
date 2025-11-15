class BookNowModel {
  final int? id;
  final String? orderId;
  final Service? service;
  final Seller? seller;
  final int? user;
  final List<Additional>? additionals;
  final String? eventTime;
  final String? eventDate;
  final String? location;
  final String? amount;
  final String? status;
  final bool? paid;
  final bool? ordered;

  BookNowModel({
    this.id,
    this.orderId,
    this.service,
    this.seller,
    this.user,
    this.additionals,
    this.eventTime,
    this.eventDate,
    this.location,
    this.amount,
    this.status,
    this.paid,
    this.ordered,
  });

  BookNowModel copyWith({
    int? id,
    String? orderId,
    Service? service,
    Seller? seller,
    int? user,
    List<Additional>? additionals,
    String? eventTime,
    String? eventDate,
    String? location,
    String? amount,
    String? status,
    bool? paid,
    bool? ordered,
  }) =>
      BookNowModel(
        id: id ?? this.id,
        orderId: orderId ?? this.orderId,
        service: service ?? this.service,
        seller: seller ?? this.seller,
        user: user ?? this.user,
        additionals: additionals ?? this.additionals,
        eventTime: eventTime ?? this.eventTime,
        eventDate: eventDate ?? this.eventDate,
        location: location ?? this.location,
        amount: amount ?? this.amount,
        status: status ?? this.status,
        paid: paid ?? this.paid,
        ordered: ordered ?? this.ordered,
      );

  factory BookNowModel.fromJson(Map<String, dynamic> json) {
    print(json["order_id"]);
    print(json["order_id"].runtimeType);
    return BookNowModel(
    id: json["id"],
    orderId: json["order_id"],
    service: json["service"] == null ? null : Service.fromJson(json["service"]),
    seller: json["seller"] == null ? null : Seller.fromJson(json["seller"]),
    user: json["user"],
    additionals: json["additionals"] == null
        ? []
        : List<Additional>.from(json["additionals"]!.map((x) => Additional.fromJson(x))),
    eventTime: json["event_time"],
    eventDate: json["event_date"], // <-- just keep the string
    location: json["location"],
    amount: json["amount"],
    status: json["status"],
    paid: json["paid"],
    ordered: json["ordered"],
  );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "order_id": orderId,
    "service": service?.toJson(),
    "seller": seller?.toJson(),
    "user": user,
    "additionals": additionals == null ? [] : List<dynamic>.from(additionals!.map((x) => x.toJson())),
    "event_time": eventTime,
    "event_date": eventDate, // <-- keep as string
    "location": location,
    "amount": amount,
    "status": status,
    "paid": paid,
    "ordered": ordered,
  };
}

class Additional {
  final String? title;
  final double? price;

  Additional({
    this.title,
    this.price,
  });

  Additional copyWith({
    String? title,
    dynamic price,
  }) =>
      Additional(
        title: title ?? this.title,
        price: price ?? this.price,
      );

  factory Additional.fromJson(Map<String, dynamic> json) => Additional(
    title: json["title"],
    price: (json["price"] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "price": price,
  };
}

class Seller {
  final String? fullName;
  final String? emailAddress;
  final String? phoneNumber;
  final String? photo;

  Seller({
    this.fullName,
    this.emailAddress,
    this.phoneNumber,
    this.photo,
  });

  Seller copyWith({
    String? fullName,
    String? emailAddress,
    String? phoneNumber,
    String? photo,
  }) =>
      Seller(
        fullName: fullName ?? this.fullName,
        emailAddress: emailAddress ?? this.emailAddress,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        photo: photo ?? this.photo,
      );

  factory Seller.fromJson(Map<String, dynamic> json) => Seller(
    fullName: json["full_name"],
    emailAddress: json["email_address"],
    phoneNumber: json["phone_number"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "email_address": emailAddress,
    "phone_number": phoneNumber,
    "photo": photo,
  };
}

class Service {
  final int? id;
  final String? title;
  final String? category;
  final double? price;
  final String? coverPhoto;

  Service({
    this.id,
    this.title,
    this.category,
    this.price,
    this.coverPhoto,
  });

  Service copyWith({
    int? id,
    String? title,
    dynamic category,
    double? price,
    String? coverPhoto,
  }) =>
      Service(
        id: id ?? this.id,
        title: title ?? this.title,
        category: category ?? this.category,
        price: price ?? this.price,
        coverPhoto: coverPhoto ?? this.coverPhoto,
      );

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    title: json["title"],
    category: json["category"],
    price: (json["price"] as num).toDouble(),
    coverPhoto: json["cover_photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "category": category,
    "price": price,
    "cover_photo": coverPhoto,
  };
}

