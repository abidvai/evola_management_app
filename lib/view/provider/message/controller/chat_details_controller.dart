
import 'package:evola/constants/helper/App_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../model/chat/chats_model.dart';
import '../../../../services/conversation/conversation_service.dart';
import '../../../../utils.dart' as utils;

class ChatDetailsController extends GetxController {
  final int convoId;

  ChatDetailsController({required this.convoId});


  RxBool isLoading = RxBool(false);
  final ConversationService conversationService = ConversationService();

  RxList<ChatsModel> messages = <ChatsModel>[].obs;
  RxString myMessage =  RxString('');



  void isMine() async {
    final userId = await AppHelper.instance.getUserId();
    messages.map((chat) {
      chat.sender?.id == userId;
      myMessage.value = chat.text ?? '';
    });
  }

  Future<void> getChats() async {
    try {
      isLoading.value = true;
      final response = await conversationService.getChats(convoId);
      final userId = await AppHelper.instance.getUserId();

      if (response.data != null) {
        messages.assignAll(response.data?.map((d){
          final myText = d.sender?.id == userId;
          return d.copyWith(myText: myText);
        }) ?? []);
      } else {
        utils.showCustomToast(text: response.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void shakeSocket() async {
    /// Socket Connection

    final token = await AppHelper.instance.getAccessToken();
    final wsUrl = Uri.parse('ws://10.10.12.10:3000/ws/chat?token=$token');
    final channel = WebSocketChannel.connect(wsUrl);

    await channel.ready;
  }

  @override
  void onInit() {
    super.onInit();
    getChats();
    shakeSocket();
  }
}