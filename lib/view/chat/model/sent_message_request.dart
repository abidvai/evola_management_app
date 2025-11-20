
class SentMessageRequest {
  final String type;
  final int receiver;
  final String text;
  final int conversation;
  final String messageType;

  SentMessageRequest({
    required this.type,
    required this.receiver,
    required this.text,
    required this.conversation,
    required this.messageType,
  });

  SentMessageRequest copyWith({
    String? type,
    int? receiver,
    String? text,
    int? conversation,
    String? messageType,
  }) =>
      SentMessageRequest(
        type: type ?? this.type,
        receiver: receiver ?? this.receiver,
        text: text ?? this.text,
        conversation: conversation ?? this.conversation,
        messageType: messageType ?? this.messageType,
      );

  factory SentMessageRequest.fromJson(Map<String, dynamic> json) => SentMessageRequest(
    type: json["type"],
    receiver: json["receiver"],
    text: json["text"],
    conversation: json["conversation"],
    messageType: json["message_type"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "receiver": receiver,
    "text": text,
    "conversation": conversation,
    "message_type": messageType,
  };
}
