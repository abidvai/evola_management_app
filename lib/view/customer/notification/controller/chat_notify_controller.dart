import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/model/chat/conversion_list_model.dart';
import 'package:evola/services/conversation/conversation_service.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../utils.dart' as utils;

class ChatNotifyController extends GetxController {
  final ConversationService conversationService = ConversationService();

  List<String> options = ['All', 'Notifications'];
  RxString selectedOption = RxString('All');
  RxList<ConversationListModel> conversationList =
      <ConversationListModel>[].obs;
  RxBool isLoading = RxBool(false);

  Future<void> getConversationList() async {
    try {
      isLoading.value = true;
      final response = await conversationService.getConversationList();

      if (response.data != null) {
        conversationList.assignAll(response.data?? []);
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
    getConversationList();
    shakeSocket();
  }
}
