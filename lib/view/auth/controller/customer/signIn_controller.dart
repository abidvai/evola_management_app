import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../main.dart';
import '../../../../services/auth_service/auth_api.dart';
import '../../../../utils.dart' as utils;

class SignInController extends GetxController {
  final TextEditingController emailController = TextEditingController(
    text: 'seller@example.com',
  );
  final TextEditingController passwordController = TextEditingController(
    text: '012012012',
  );


  AuthService authService = AuthService();

  RxnString emailError = RxnString();
  RxnString passwordError = RxnString();
  RxBool isLoading = RxBool(false);

  Future<void> signIn(String email, String password) async {
    try {
      isLoading.value = true;

      if (emailController.text.isEmpty) {
        emailError.value = '* Please enter your email address';
        return null;
      }

      if (passwordController.text.isEmpty) {
        passwordError.value = '* Enter your password';
        return null;
      }

      final result = await authService.signIn(email, password);

      if (result.data != null) {

        if (result.data?.role == 'Buyer') {
          myRoutes.go(CustomRouts.customerHome);

          /// ----------------------------
          /// CONNECT SOCKET
          /// ----------------------------
          final token = await AppHelper.instance.getAccessToken();
          final wsUrl = Uri.parse('ws://10.10.12.10:3000/ws/chat?token=$token');

          channel = WebSocketChannel.connect(wsUrl);
          await channel?.ready;
        } else if (result.data?.role  == 'Seller') {
          myRoutes.go(CustomRouts.providerHome);

          /// ----------------------------
          /// CONNECT SOCKET
          /// ----------------------------
          final token = await AppHelper.instance.getAccessToken();
          final wsUrl = Uri.parse('ws://10.10.12.10:3000/ws/chat?token=$token');

          channel = WebSocketChannel.connect(wsUrl);
          await channel?.ready;
        }
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
  }
}
