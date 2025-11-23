
class OfferActivity {
  final String type;
  final int messageId;
  final String status;

  OfferActivity({
    required this.type,
    required this.messageId,
    required this.status,
  });

  OfferActivity copyWith({
    String? type,
    int? messageId,
    String? status,
  }) =>
      OfferActivity(
        type: type ?? this.type,
        messageId: messageId ?? this.messageId,
        status: status ?? this.status,
      );

  factory OfferActivity.fromJson(Map<String, dynamic> json) => OfferActivity(
    type: json["type"],
    messageId: json["message_id"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "message_id": messageId,
    "status": status,
  };
}
