import 'dart:convert';
import 'dart:io';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/model/order_model/order_history_model.dart';
import 'package:evola/view/chat/model/offer_activity.dart';
import 'package:evola/view/chat/model/sent_message_request.dart';
import 'package:evola/view/customer/notification/controller/chat_notify_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../constants/enum/offer_status.dart';
import '../../../../main.dart';
import '../../../../model/chat/chats_model.dart';
import '../../../../model/chat/conversion_list_model.dart';
import '../../../../services/conversation/conversation_service.dart';
import '../../../../utils.dart' as utils;
import '../../../customer/order/controller/order_controller.dart';
import '../../order/model/order_Status_change.dart';

class ChatDetailsController extends GetxController {
  RxBool isLoading = RxBool(false);
  final ConversationService conversationService = ConversationService();
  final ChatNotifyController chatNotifyController =
      Get.find<ChatNotifyController>();

  final OrderController orderHistoryController = Get.put(OrderController());

  TextEditingController messageController = TextEditingController();

  RxList<ChatsModel> messages = <ChatsModel>[].obs;

  /// ----------------------------
  /// Load Chat History API
  /// ----------------------------
  Future<void> getChats(int convoId) async {
    try {
      isLoading.value = true;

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

          // Log all events for debugging
          print("Socket Event Type: ${data["type"]}");
          print("Socket Data: $data");

          // Skip connection events
          if (data["type"] == "connection.open") return;

          // Handle different message types
          if (data["type"] == "chat.message" ||
              data["type"] == "chat.offer" ||
              data["type"] == "message.sent") {
            await _handleNewMessage(data["data"]);
          }
          // Handle offer status updates
          else if (data["type"] == "offer.status" ||
              data["type"] == "offer.update") {
            await _handleOfferUpdate(data["data"]);
          }
        } catch (e) {
          print(" Socket event error: $e");
        }
      },
      onError: (error) {
        print(" Socket stream error: $error");
      },
    );
  }

  /// ----------------------------
  /// Handle New Message/Offer
  /// ----------------------------
  Future<void> _handleNewMessage(dynamic messageData) async {
    try {
      final userId = await AppHelper.instance.getUserId();

      final newMsg = ChatsModel.fromJson(
        messageData,
      ).copyWith(myText: messageData["sender"]["id"] == userId);

      final index = messages.indexWhere((m) => m.id == newMsg.id);

      if (index != -1) {
        // Update existing message
        messages[index] = newMsg;
        print("Message updated: ${newMsg.id}");
      } else {
        // Add new message
        messages.insert(0, newMsg);
        print("New message added: ${newMsg.id}");
      }

      //  Update conversation list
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
      final messageId = offerData["message_id"] ?? offerData["messageId"];
      final status = offerData["status"];

      if (messageId == null) return;

      final index = messages.indexWhere((m) => m.id == messageId);

      if (index != -1) {
        final msg = messages[index];
        messages[index] = msg.copyWith(
          offer: msg.offer?.copyWith(status: status),
        );

        messages.refresh();
        final orderIndex = orderHistoryController.filteredOrderList.indexWhere(
          (d) => messages[index].offer?.service?.id == d.service?.id,
        );
        final updateOrder = orderHistoryController.filteredOrderList[orderIndex]
            .copyWith(amount: messages[orderIndex].offer?.price);
        orderHistoryController.filteredOrderList[orderIndex] = updateOrder;
        orderHistoryController.filteredOrderList.refresh();

        await orderHistoryController.fetchOrderHistory();
        orderHistoryController.filteredOrderList.refresh();
        print("Offer updated: $messageId - Status: $status");
      }
    } catch (e) {
      print("Handle offer update error: $e");
    }
  }

  /// ----------------------------
  /// Update Conversation List
  /// ----------------------------
  Future<void> _updateConversationList(ChatsModel newMsg) async {
    String lastMsg = "";

    if (newMsg.messageType == MessageType.TEXT) {
      lastMsg = newMsg.text ?? "";
    } else if (newMsg.messageType == MessageType.MEDIA) {
      lastMsg = "Media";
    } else if (newMsg.messageType == MessageType.OFFER) {
      lastMsg = "Offer";
    }

    final convoIndex = chatNotifyController.conversationList.indexWhere(
      (c) => c.id == newMsg.conversation,
    );

    if (convoIndex != -1) {
      chatNotifyController.conversationList[convoIndex] = chatNotifyController
          .conversationList[convoIndex]
          .copyWith(lastMessage: LastMessage(text: lastMsg));
    }
  }

  /// ----------------------------
  /// SEND MESSAGE (Media + Text Supported)
  /// ----------------------------
  void sentMessage(SentMessageRequest data) async {
    // Validation
    if (data.text.isEmpty || data.text.trim().isEmpty) {
      print(" Empty message");
      return;
    }

    // Socket connection check
    if (channel == null) {
      print(" Socket not connected!");
      utils.showCustomToast(text: "Connection lost. Please try again.");
      return;
    }

    try {
      // Send message
      final jsonData = jsonEncode(data.toJson());
      print(" Sending message: $jsonData");

      channel!.sink.add(jsonData);

      // Clear input field
      messageController.clear();

      // Refresh conversation list
      await chatNotifyController.getConversationList();

      print("Message sent successfully");
    } catch (e) {
      print(" Error sending message: $e");
      utils.showCustomToast(text: "Failed to send message");
    }
  }

  Future<void> sentImage(
    String conversation,
    String receiver,
    String messageType,
    List<File> media,
  ) async {
    final token = await AppHelper.instance.getAccessToken();
    if (token == null) return;

    final result = await conversationService.sentImage(
      conversation,
      receiver,
      messageType,
      media,
      token,
    );

    if (result == true) {
      print('image sent');
    } else {
      print('image not sent!');
    }
  }

  void setOfferActivity(OfferActivity orderActivity) {
    if (channel == null) {
      utils.showCustomToast(text: "Connection lost");
      return;
    }

    try {
      final jsonData = jsonEncode(orderActivity.toJson());
      print("Sending offer activity: $jsonData");

      channel!.sink.add(jsonData);

      // Optimistic UI update
      final index = messages.indexWhere((m) => m.id == orderActivity.messageId);
      if (index != -1) {
        final msg = messages[index];
        messages[index] = msg.copyWith(
          offer: msg.offer?.copyWith(
            status: OfferStatus.values
                .firstWhere((e) => e.name == orderActivity.status)
                .name,
          ),
        );

        messages.refresh();
        print("Offer status updated locally");
      }
    } catch (e) {
      print("Set offer activity error: $e");
      utils.showCustomToast(text: "Failed to update offer");
    }
  }

  @override
  void onInit() {
    super.onInit();
    getChatsEvent();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
