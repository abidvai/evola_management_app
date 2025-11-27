import 'dart:convert';
import 'dart:io';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/model/chat/chat_join_model.dart';
import 'package:evola/view/chat/model/offer_activity.dart';
import 'package:evola/view/chat/model/sent_message_request.dart';
import 'package:evola/view/customer/notification/controller/chat_notify_controller.dart';
import 'package:evola/view/provider/message/controller/provider_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constants/enum/offer_status.dart';
import '../../../../main.dart';
import '../../../../model/chat/chats_model.dart';
import '../../../../model/chat/conversion_list_model.dart';
import '../../../../services/conversation/conversation_service.dart';
import '../../../../utils.dart' as utils;
import '../../../customer/order/controller/order_controller.dart';

class ChatDetailsController extends GetxController {
  RxBool isLoading = RxBool(false);
  final ConversationService conversationService = ConversationService();
  final ChatNotifyController chatNotifyController = Get.put(ChatNotifyController());
  ProviderChatController providerChatController = Get.put(ProviderChatController());
  final OrderController orderHistoryController = Get.put(OrderController());

  TextEditingController messageController = TextEditingController();
  RxList<ChatsModel> messages = <ChatsModel>[].obs;
  Rxn<ChatJoinModel> chatJoinData = Rxn<ChatJoinModel>(null);

  /// ----------------------------
  /// Load Chat History API
  /// ----------------------------
  Future<void> getChats(int convoId) async {
    try {
      isLoading.value = true;
      if (convoId == 0) return;

      final response = await conversationService.getChats(convoId);
      final userId = await AppHelper.instance.getUserId();

      if (response.data != null) {
        messages.assignAll(
          response.data!.map((d) {
            final isMine = d.sender?.id == userId;
            return d.copyWith(myText: isMine);
          }).toList(),
        );
      } else {
        utils.showCustomToast(text: response.error ?? '');
      }
    } catch (e) {
      print("CHAT LOAD ERROR: $e");
    } finally {
      isLoading.value = false;
    }
  }

  /// ----------------------------
  /// SOCKET EVENT LISTENER
  /// ----------------------------
  void getChatsEvent() {
    channel?.stream.listen(
          (event) async {
        try {
          final data = jsonDecode(event);
          final eventType = data["type"];

          print("Socket Event Type: $eventType");

          if (eventType == "connection.open") return;

          switch (eventType) {
            case "chat.message":
            case "chat.offer":
            case "message.sent":
              await _handleNewMessage(data["data"]);
              break;

            case "offer.status":
            case "offer.update":
            case "chat.update_offer":
              await _handleOfferUpdate(data["data"]);
              break;

            case "chat.join":
              chatJoinData.value = ChatJoinModel.fromJson(data["data"]);
              break;

            default:
              print("Unhandled socket event: $eventType");
              break;
          }
        } catch (e) {
          print("Socket event error: $e");
        }
      },
      onError: (error) => print("Socket stream error: $error"),
    );
  }

  /// ----------------------------
  /// Handle New Message / Offer
  /// ----------------------------
  Future<void> _handleNewMessage(dynamic messageData) async {
    try {
      final userId = await AppHelper.instance.getUserId();

      final newMsg = ChatsModel.fromJson(messageData)
          .copyWith(myText: messageData["sender"]["id"] == userId);

      final index = messages.indexWhere((m) => m.id == newMsg.id);

      if (index != -1) {
        messages[index] = newMsg;
        print("Message updated: ${newMsg.id}");
      } else {
        messages.insert(0, newMsg);
        print("New message added: ${newMsg.id}");
      }

      await _updateConversationList(newMsg);
    } catch (e) {
      print("Handle message error: $e");
    }
  }

  /// ----------------------------
  /// Handle Offer Status Update
  /// ----------------------------
  Future<void> _handleOfferUpdate(dynamic offerData) async {
    try {
      final messageId = offerData["message_id"] ??
          offerData["messageId"] ??
          offerData["id"];

      final status = offerData["status"] ??
          offerData["offer"]?["status"];

      if (messageId == null) {
        print("Missing message ID in offer update!");
        return;
      }

      final index = messages.indexWhere((m) => m.id == messageId);

      if (index == -1) {
        print("Message $messageId not found. Refetching...");
        final convoId = offerData["conversation"] ?? offerData["conversation_id"];
        if (convoId != null) await getChats(convoId);
        return;
      }

      final msg = messages[index];

      messages[index] = msg.copyWith(
        offer: msg.offer?.copyWith(status: status),
      );
      messages.refresh();

      /// Update order list (if matched)
      final orderIndex = orderHistoryController.filteredOrderList.indexWhere(
            (d) => d.service?.id == msg.offer?.service?.id,
      );

      if (orderIndex != -1) {
        final updatedOrder = orderHistoryController.filteredOrderList[orderIndex]
            .copyWith(amount: msg.offer?.price);

        orderHistoryController.filteredOrderList[orderIndex] = updatedOrder;
        orderHistoryController.filteredOrderList.refresh();
      }

      await chatNotifyController.getConversationList();
      await providerChatController.getConversationList();

      print("Offer updated: $messageId → $status");
    } catch (e) {
      print("Handle offer update error: $e");
    }
  }

  /// ----------------------------
  /// Update Conversation last message
  /// ----------------------------
  Future<void> _updateConversationList(ChatsModel newMsg) async {
    String lastMsg = newMsg.messageType == MessageType.TEXT
        ? (newMsg.text ?? "")
        : newMsg.messageType == MessageType.MEDIA
        ? "Media"
        : "Offer";

    final convoIndex = chatNotifyController.conversationList.indexWhere(
          (c) => c.id == newMsg.conversation,
    );

    if (convoIndex != -1) {
      chatNotifyController.conversationList[convoIndex] =
          chatNotifyController.conversationList[convoIndex]
              .copyWith(lastMessage: LastMessage(text: lastMsg));
    }
  }

  /// ----------------------------
  /// SEND MESSAGE
  /// ----------------------------
  void sentMessage(SentMessageRequest data) async {
    if (data.text.trim().isEmpty) return;

    if (channel == null) {
      utils.showCustomToast(text: "Connection lost. Please try again.");
      return;
    }

    try {
      final jsonData = jsonEncode(data.toJson());
      channel!.sink.add(jsonData);

      messageController.clear();

      await chatNotifyController.getConversationList();
      await providerChatController.getConversationList();
    } catch (e) {
      utils.showCustomToast(text: "Failed to send message");
    }
  }

  /// ----------------------------
  /// SEND IMAGE
  /// ----------------------------
  Future<void> sentImage(
      String conversation,
      String receiver,
      String messageType,
      List<File> media,
      ) async {
    final token = await AppHelper.instance.getAccessToken();
    if (token == null) return;

    final ok = await conversationService.sentImage(
      conversation,
      receiver,
      messageType,
      media,
      token,
    );

    print(ok ? "image sent" : "image not sent");
  }

  /// ----------------------------
  /// ACCEPT / DECLINE OFFER
  /// ----------------------------
  void setOfferActivity(OfferActivity orderActivity) {
    if (channel == null) {
      utils.showCustomToast(text: "Connection lost");
      return;
    }

    try {
      final jsonData = jsonEncode(orderActivity.toJson());
      channel!.sink.add(jsonData);

      final index =
      messages.indexWhere((m) => m.id == orderActivity.messageId);

      if (index != -1) {
        final msg = messages[index];
        messages[index] = msg.copyWith(
          offer: msg.offer?.copyWith(
            status: orderActivity.status,
          ),
        );
        messages.refresh();
        orderHistoryController.fetchOrderHistory();
      }
    } catch (e) {
      utils.showCustomToast(text: "Failed to update offer");
    }
  }

  /// ----------------------------
  /// JOIN CHAT ROOM FOR REAL-TIME
  /// ----------------------------
  void chatFirstTime(int receiverId) {
    channel?.sink.add(
      jsonEncode({"type": "chat.join", "receiver": receiverId}),
    );
  }

  /// ----------------------------
  /// INIT
  /// ----------------------------
  @override
  void onInit() {
    super.onInit();
    getChatsEvent();

    /// auto join room if provided
    final args = Get.arguments;
    if (args != null && args['receiverId'] != null) {
      chatFirstTime(args['receiverId']);
    }

    ever(chatJoinData, (joinData) {
      if (joinData != null) {
        getChats(joinData.conversation);
      }
    });
  }
}
