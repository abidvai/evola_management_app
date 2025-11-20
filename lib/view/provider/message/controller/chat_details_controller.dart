import 'dart:convert';
import 'dart:io';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/view/chat/model/sent_message_request.dart';
import 'package:evola/view/customer/notification/controller/chat_notify_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../main.dart';
import '../../../../model/chat/chats_model.dart';
import '../../../../model/chat/conversion_list_model.dart';
import '../../../../services/conversation/conversation_service.dart';
import '../../../../utils.dart' as utils;

class ChatDetailsController extends GetxController {


  RxBool isLoading = RxBool(false);
  final ConversationService conversationService = ConversationService();
  final ChatNotifyController chatNotifyController =
      Get.find<ChatNotifyController>();

  TextEditingController messageController = TextEditingController();

  RxList<ChatsModel> messages = <ChatsModel>[].obs;

  void a() {
    messages.map((e) {
      e.
    });
  }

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
    channel?.stream.listen((event) async {
      final data = jsonDecode(event);

      if (data["type"] == "connection.open") return;
      if (data["type"] != "chat.message") return;

      final message = data["data"];
      final userId = await AppHelper.instance.getUserId();

      final msg = ChatsModel.fromJson(
        message,
      ).copyWith(myText: message["sender"]["id"] == userId);

      messages.insert(0, msg);

      /// ----------------------------
      /// Update Conversation List Last Message
      /// ----------------------------
      String lastMsg = "";

      if (msg.messageType == MessageType.TEXT) {
        lastMsg = msg.text ?? "";
      } else if (msg.messageType == MessageType.MEDIA) {
        lastMsg = "Media";
      } else if (msg.messageType == MessageType.OFFER) {
        lastMsg = "Offer";
      }

      final convoIndex = chatNotifyController.conversationList.indexWhere(
        (c) => c.id == msg.conversation,
      );

      if (convoIndex != -1) {
        chatNotifyController.conversationList[convoIndex] = chatNotifyController
            .conversationList[convoIndex]
            .copyWith(lastMessage: LastMessage(text: lastMsg));
      }
    });
  }

  /// ----------------------------
  /// SEND MESSAGE (Media + Text Supported)
  /// ----------------------------
  void sentMessage(SentMessageRequest data) async {
    if ((data.text == null || data.text.trim().isEmpty)) {
      return;
    }

    channel?.sink.add(jsonEncode(data.toJson()));
    await chatNotifyController.getConversationList();
  }


  Future<void> sentImage(
    String conversation,
    String receiver,
    String messageType,
    List<File> media,
  ) async {
    try {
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
    } catch (e) {
      print(e);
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
