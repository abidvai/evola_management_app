import 'package:evola/routes.dart';
import 'package:evola/services/auth_service/auth_api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;

class SignInController extends GetxController {
  final TextEditingController emailController = TextEditingController(text: 'abid1660@gmail.com');
  final TextEditingController passwordController = TextEditingController(text: '1660');

  AuthService authService = AuthService();

  RxnString emailError = RxnString();
  RxnString passwordError = RxnString();
  RxBool isLoading = RxBool(false);

  Future<void> signIn(String email, String password) async {
    try {
      isLoading.value = true;

      if (emailController.text.isEmpty) {
        emailError.value = '* Please enter your email address';
        return;
      }

      if (passwordController.text.isEmpty) {
        passwordError.value = '* Enter your password';
        return;
      }

      await authService.signIn(email, password).then((value) {
        if (value.data != null) {
          utils.showCustomToast(
            text: 'login successfully',
            toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
          );
          myRoutes.go(CustomRouts.customerHome);
        } else {
          utils.showCustomToast(text: value.error ?? 'something went wrong');
        }
      });
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
  }
}
