
import 'package:evola/constants/enum/offer_status.dart';

class MessagesModel {
  final int? id;
  final int? conversation;
  final Receiver? sender;
  final Receiver? receiver;
  final String? text;
  final int? service;
  final Offer? offer;
  final String? media;
  final MessageType? messageType;
  final bool? seen;
  final DateTime? createdAt;

  MessagesModel({
    this.id,
    this.conversation,
    this.sender,
    this.receiver,
    this.text,
    this.service,
    this.offer,
    this.media,
    this.messageType,
    this.seen,
    this.createdAt,
  });

  MessagesModel copyWith({
    int? id,
    int? conversation,
    Receiver? sender,
    Receiver? receiver,
    String? text,
    int? service,
    Offer? offer,
    String? media,
    MessageType? messageType,
    bool? seen,
    DateTime? createdAt,
  }) =>
      MessagesModel(
        id: id ?? this.id,
        conversation: conversation ?? this.conversation,
        sender: sender ?? this.sender,
        receiver: receiver ?? this.receiver,
        text: text ?? this.text,
        service: service ?? this.service,
        offer: offer ?? this.offer,
        media: media ?? this.media,
        messageType: messageType ?? this.messageType,
        seen: seen ?? this.seen,
        createdAt: createdAt ?? this.createdAt,
      );

  factory MessagesModel.fromJson(Map<String, dynamic> json) => MessagesModel(
    id: json["id"],
    conversation: json["conversation"],
    sender: json["sender"] == null ? null : Receiver.fromJson(json["sender"]),
    receiver: json["receiver"] == null ? null : Receiver.fromJson(json["receiver"]),
    text: json["text"],
    service: json["service"],
    offer: json["offer"] == null ? null : Offer.fromJson(json["offer"]),
    media: json["media"],
    messageType: messageTypeValues.map[json["message_type"]]!,
    seen: json["seen"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "conversation": conversation,
    "sender": sender?.toJson(),
    "receiver": receiver?.toJson(),
    "text": text,
    "service": service,
    "offer": offer?.toJson(),
    "media": media,
    "message_type": messageTypeValues.reverse[messageType],
    "seen": seen,
    "created_at": createdAt?.toIso8601String(),
  };
}

enum MessageType {
  MEDIA,
  OFFER,
  TEXT
}

final messageTypeValues = EnumValues({
  "Media": MessageType.MEDIA,
  "Offer": MessageType.OFFER,
  "Text": MessageType.TEXT
});

class Offer {
  final int? id;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? description;
  final String? location;
  final String? eventTime;
  final DateTime? eventDate;
  final String? price;
  final OfferStatus status;
  final Service? service;
  final int? receiver;

  Offer({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.description,
    this.location,
    this.eventTime,
    this.eventDate,
    this.price,
    required this.status,
    this.service,
    this.receiver,
  });

  Offer copyWith({
    int? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? description,
    String? location,
    String? eventTime,
    DateTime? eventDate,
    String? price,
    OfferStatus? status,
    Service? service,
    int? receiver,
  }) =>
      Offer(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        description: description ?? this.description,
        location: location ?? this.location,
        eventTime: eventTime ?? this.eventTime,
        eventDate: eventDate ?? this.eventDate,
        price: price ?? this.price,
        status: status ?? this.status,
        service: service ?? this.service,
        receiver: receiver ?? this.receiver,
      );

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
    id: json["id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    description: json["description"],
    location: json["location"],
    eventTime: json["event_time"],
    eventDate: json["event_date"] == null ? null : DateTime.parse(json["event_date"]),
    price: json["price"],
    status: OfferStatus.values.firstWhere((e) => e.name == json['status']),
    service: json["service"] == null ? null : Service.fromJson(json["service"]),
    receiver: json["receiver"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "description": description,
    "location": location,
    "event_time": eventTime,
    "event_date": "${eventDate!.year.toString().padLeft(4, '0')}-${eventDate!.month.toString().padLeft(2, '0')}-${eventDate!.day.toString().padLeft(2, '0')}",
    "price": price,
    "status": status.name.toString(),
    "service": service?.toJson(),
    "receiver": receiver,
  };
}

class Service {
  final int? id;
  final String? title;
  final String? coverPhoto;
  final String? price;

  Service({
    this.id,
    this.title,
    this.coverPhoto,
    this.price,
  });

  Service copyWith({
    int? id,
    String? title,
    String? coverPhoto,
    String? price,
  }) =>
      Service(
        id: id ?? this.id,
        title: title ?? this.title,
        coverPhoto: coverPhoto ?? this.coverPhoto,
        price: price ?? this.price,
      );

  factory Service.fromJson(Map<String, dynamic> json) => Service(
    id: json["id"],
    title: json["title"],
    coverPhoto: json["cover_photo"],
    price: json["price"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "cover_photo": coverPhoto,
    "price": price,
  };
}

class Receiver {
  final int? id;
  final FullName? fullName;
  final String? photo;

  Receiver({
    this.id,
    this.fullName,
    this.photo,
  });

  Receiver copyWith({
    int? id,
    FullName? fullName,
    String? photo,
  }) =>
      Receiver(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        photo: photo ?? this.photo,
      );

  factory Receiver.fromJson(Map<String, dynamic> json) => Receiver(
    id: json["id"],
    fullName: fullNameValues.map[json["full_name"]]!,
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": fullNameValues.reverse[fullName],
    "photo": photo,
  };
}

enum FullName {
  HASIBUR_RAHMAN_AKASH,
  MOINUL_HOSSAIN_NABIL
}

final fullNameValues = EnumValues({
  "Hasibur Rahman Akash": FullName.HASIBUR_RAHMAN_AKASH,
  "Moinul Hossain Nabil": FullName.MOINUL_HOSSAIN_NABIL
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
