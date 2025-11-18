
class ConversationListModel {
  final int id;
  final String? conversationId;
  final List<dynamic>? currentlyInInbox;
  final ChatWith? chatWith;
  final LastMessage? lastMessage;

  ConversationListModel({
    required this.id,
    this.conversationId,
    this.currentlyInInbox,
    this.chatWith,
    this.lastMessage,
  });

  ConversationListModel copyWith({
    int? id,
    String? conversationId,
    List<dynamic>? currentlyInInbox,
    ChatWith? chatWith,
    LastMessage? lastMessage,
  }) =>
      ConversationListModel(
        id: id ?? this.id,
        conversationId: conversationId ?? this.conversationId,
        currentlyInInbox: currentlyInInbox ?? this.currentlyInInbox,
        chatWith: chatWith ?? this.chatWith,
        lastMessage: lastMessage ?? this.lastMessage,
      );

  factory ConversationListModel.fromJson(Map<String, dynamic> json) => ConversationListModel(
    id: json["id"],
    conversationId: json["conversation_id"],
    currentlyInInbox: json["currently_in_inbox"] == null ? [] : List<dynamic>.from(json["currently_in_inbox"]!.map((x) => x)),
    chatWith: json["chat_with"] == null ? null : ChatWith.fromJson(json["chat_with"]),
    lastMessage: json["last_message"] == null ? null : LastMessage.fromJson(json["last_message"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "conversation_id": conversationId,
    "currently_in_inbox": currentlyInInbox == null ? [] : List<dynamic>.from(currentlyInInbox!.map((x) => x)),
    "chat_with": chatWith?.toJson(),
    "last_message": lastMessage?.toJson(),
  };
}

class ChatWith {
  final int? id;
  final String? fullName;
  final String? photo;
  final bool? isOnline;
  final DateTime? lastLogin;

  ChatWith({
    this.id,
    this.fullName,
    this.photo,
    this.isOnline,
    this.lastLogin,
  });

  ChatWith copyWith({
    int? id,
    String? fullName,
    String? photo,
    bool? isOnline,
    DateTime? lastLogin,
  }) =>
      ChatWith(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        photo: photo ?? this.photo,
        isOnline: isOnline ?? this.isOnline,
        lastLogin: lastLogin ?? this.lastLogin,
      );

  factory ChatWith.fromJson(Map<String, dynamic> json) => ChatWith(
    id: json["id"],
    fullName: json["full_name"],
    photo: json["photo"],
    isOnline: json["is_online"],
    lastLogin: json["last_login"] == null ? null : DateTime.parse(json["last_login"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": fullName,
    "photo": photo,
    "is_online": isOnline,
    "last_login": lastLogin?.toIso8601String(),
  };
}

class LastMessage {
  final int? id;
  final int? conversation;
  final Receiver? sender;
  final Receiver? receiver;
  final String? text;
  final dynamic service;
  final dynamic offer;
  final dynamic media;
  final String? messageType;
  final bool? seen;
  final DateTime? createdAt;

  LastMessage({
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

  LastMessage copyWith({
    int? id,
    int? conversation,
    Receiver? sender,
    Receiver? receiver,
    String? text,
    dynamic service,
    dynamic offer,
    dynamic media,
    String? messageType,
    bool? seen,
    DateTime? createdAt,
  }) =>
      LastMessage(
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

  factory LastMessage.fromJson(Map<String, dynamic> json) => LastMessage(
    id: json["id"],
    conversation: json["conversation"],
    sender: json["sender"] == null ? null : Receiver.fromJson(json["sender"]),
    receiver: json["receiver"] == null ? null : Receiver.fromJson(json["receiver"]),
    text: json["text"],
    service: json["service"],
    offer: json["offer"],
    media: json["media"],
    messageType: json["message_type"],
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
    "offer": offer,
    "media": media,
    "message_type": messageType,
    "seen": seen,
    "created_at": createdAt?.toIso8601String(),
  };
}

class Receiver {
  final int? id;
  final String? fullName;
  final String? photo;

  Receiver({
    this.id,
    this.fullName,
    this.photo,
  });

  Receiver copyWith({
    int? id,
    String? fullName,
    String? photo,
  }) =>
      Receiver(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        photo: photo ?? this.photo,
      );

  factory Receiver.fromJson(Map<String, dynamic> json) => Receiver(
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
