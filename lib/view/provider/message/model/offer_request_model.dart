
class OfferRequest {
  final String? type;
  final int? receiver;
  final int? service;
  final int? conversation;
  final String? messageType;
  final OfferData? offerData;

  OfferRequest({
    this.type,
    this.receiver,
    this.service,
    this.conversation,
    this.messageType,
    this.offerData,
  });

  OfferRequest copyWith({
    String? type,
    int? receiver,
    int? service,
    int? conversation,
    String? messageType,
    OfferData? offerData,
  }) =>
      OfferRequest(
        type: type ?? this.type,
        receiver: receiver ?? this.receiver,
        service: service ?? this.service,
        conversation: conversation ?? this.conversation,
        messageType: messageType ?? this.messageType,
        offerData: offerData ?? this.offerData,
      );

  factory OfferRequest.fromJson(Map<String, dynamic> json) => OfferRequest(
    type: json["type"],
    receiver: json["receiver"],
    service: json["service"],
    conversation: json["conversation"],
    messageType: json["message_type"],
    offerData: json["offer_data"] == null ? null : OfferData.fromJson(json["offer_data"]),
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "receiver": receiver,
    "service": service,
    "conversation": conversation,
    "message_type": messageType,
    "offer_data": offerData?.toJson(),
  };
}

class OfferData {
  final String? description;
  final String? location;
  final String? placeId;
  final String? latitude;
  final String? longitude;
  final String? eventTime;
  final DateTime? eventDate;
  final String? price;

  OfferData({
    this.description,
    this.location,
    this.placeId,
    this.latitude,
    this.longitude,
    this.eventTime,
    this.eventDate,
    this.price,
  });

  OfferData copyWith({
    String? description,
    String? location,
    String? placeId,
    String? latitude,
    String? longitude,
    String? eventTime,
    DateTime? eventDate,
    String? price,
  }) =>
      OfferData(
        description: description ?? this.description,
        location: location ?? this.location,
        placeId: placeId ?? this.placeId,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        eventTime: eventTime ?? this.eventTime,
        eventDate: eventDate ?? this.eventDate,
        price: price ?? this.price,
      );

  factory OfferData.fromJson(Map<String, dynamic> json) => OfferData(
    description: json["description"],
    location: json["location"],
    placeId: json["place_id"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    eventTime: json["event_time"],
    eventDate: json["event_date"] == null ? null : DateTime.parse(json["event_date"]),
    price: json["price"],
  );

  Map<String, dynamic> toJson() => {
    "description": description,
    "location": location,
    "place_id": placeId,
    "latitude": latitude,
    "longitude": longitude,
    "event_time": eventTime,
    "event_date": "${eventDate!.year.toString().padLeft(4, '0')}-${eventDate!.month.toString().padLeft(2, '0')}-${eventDate!.day.toString().padLeft(2, '0')}",
    "price": price,
  };
}
