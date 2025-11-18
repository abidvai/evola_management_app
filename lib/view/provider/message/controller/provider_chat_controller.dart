
import 'package:evola/constants/credential.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../model/chat/conversion_list_model.dart';
import '../../../../services/conversation/conversation_service.dart';
import '../../../../utils.dart' as utils;

class ProviderChatController extends GetxController {
  final ConversationService conversationService = ConversationService();

  List<String> options = ['All', 'Unread'];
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

  @override
  void onInit() async{
    super.onInit();
    getConversationList();

    /// Socket Connection

    final token = await AppHelper.instance.getAccessToken();
    final wsUrl = Uri.parse('${AppCredentials.wsDomain}/ws/chat?token=$token');
    final channel = WebSocketChannel.connect(wsUrl);

    await channel.ready;
  }
}
