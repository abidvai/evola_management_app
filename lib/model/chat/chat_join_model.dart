

class ChatJoinModel{
  final int conversation;
  final String conversationId;
  final int receiver;
  final List<int> usersIdsWhoAreCurrentlyInbox;

  ChatJoinModel({
    required this.conversation,
    required this.conversationId,
    required this.receiver,
    required this.usersIdsWhoAreCurrentlyInbox,
  });

  // Deserialize from JSON
  factory ChatJoinModel.fromJson(Map<String, dynamic> json) {
    return ChatJoinModel(
      conversation: json['conversation'],
      conversationId: json['conversation_id'],
      receiver: json['receiver'],
      usersIdsWhoAreCurrentlyInbox: List<int>.from(json['users_ids_who_are_currently_inbox']),
    );
  }

  // Serialize to JSON
  Map<String, dynamic> toJson() {
    return {
      'conversation': conversation,
      'conversation_id': conversationId,
      'receiver': receiver,
      'users_ids_who_are_currently_inbox': usersIdsWhoAreCurrentlyInbox,
    };
  }
}
