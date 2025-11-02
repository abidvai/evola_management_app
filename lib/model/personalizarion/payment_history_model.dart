class PaymentHistoryModel {
  int? id;
  String? orderId;
  Service? service;
  Seller? seller;
  int? user;
  List<Additionals>? additional;
  String? eventTime;
  String? eventDate;
  String? location;
  String? amount;
  String? status;
  bool? paid;
  bool? ordered;
  String? paymentMethod;

  PaymentHistoryModel(
      {this.id,
        this.orderId,
        this.service,
        this.seller,
        this.user,
        this.additional,
        this.eventTime,
        this.eventDate,
        this.location,
        this.amount,
        this.status,
        this.paid,
        this.ordered,
        this.paymentMethod});

  PaymentHistoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    service =
    json['service'] != null ? new Service.fromJson(json['service']) : null;
    seller =
    json['seller'] != null ? new Seller.fromJson(json['seller']) : null;
    user = json['user'];
    if (json['additional'] != null) {
      additional = <Additionals>[];
      json['additional'].forEach((v) {
        additional!.add(new Additionals.fromJson(v));
      });
    }
    eventTime = json['event_time'];
    eventDate = json['event_date'];
    location = json['location'];
    amount = json['amount'];
    status = json['status'];
    paid = json['paid'];
    ordered = json['ordered'];
    paymentMethod = json['payment_method'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['order_id'] = this.orderId;
    if (this.service != null) {
      data['service'] = this.service!.toJson();
    }
    if (this.seller != null) {
      data['seller'] = this.seller!.toJson();
    }
    data['user'] = this.user;
    if (this.additional != null) {
      data['additionals'] = this.additional!.map((v) => v.toJson()).toList();
    }
    data['event_time'] = this.eventTime;
    data['event_date'] = this.eventDate;
    data['location'] = this.location;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['paid'] = this.paid;
    data['ordered'] = this.ordered;
    data['payment_method'] = this.paymentMethod;
    return data;
  }
}

class Service {
  int? id;
  String? title;
  String? category;
  String? coverPhoto;

  Service({this.id, this.title, this.category, this.coverPhoto});

  Service.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    category = json['category'];
    coverPhoto = json['cover_photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['category'] = this.category;
    data['cover_photo'] = this.coverPhoto;
    return data;
  }
}

class Seller {
  String? fullName;
  String? photo;

  Seller({this.fullName, this.photo});

  Seller.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['full_name'] = this.fullName;
    data['photo'] = this.photo;
    return data;
  }
}

// To parse this JSON data, do
//

class Additionals {
  final int? id;
  final int? service;
  final String? title;
  final String? description;
  final String? image;
  final dynamic price;

  Additionals({
    this.id,
    this.service,
    this.title,
    this.description,
    this.image,
    this.price,
  });

  Additionals copyWith({
    int? id,
    int? service,
    String? title,
    String? description,
    String? image,
    dynamic price,
  }) =>
      Additionals(
        id: id ?? this.id,
        service: service ?? this.service,
        title: title ?? this.title,
        description: description ?? this.description,
        image: image ?? this.image,
        price: price ?? this.price,
      );

  factory Additionals.fromJson(Map<String, dynamic> json) => Additionals(
    id: json["id"],
    service: json["service"],
    title: json["title"],
    description: json["description"],
    image: json["image"],
    price: json["price"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service": service,
    "title": title,
    "description": description,
    "image": image,
    "price": price,
  };
}

