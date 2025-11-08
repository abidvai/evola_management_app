import 'package:evola/routes.dart';
import 'package:evola/services/auth_service/auth_api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;

class SignInController extends GetxController {
  final TextEditingController emailController = TextEditingController(text: 'seller@example.com');
  final TextEditingController passwordController = TextEditingController(text: '012012012');

  AuthService authService = AuthService();

  RxnString emailError = RxnString();
  RxnString passwordError = RxnString();
  RxBool isLoading = RxBool(false);

  Future<bool?> signIn(String email, String password) async {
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

      if(result.data != null) {
        return true;
      }else {
        return false;
      }

    } catch (e) {
      print(e.toString());
      return false;
    } finally {
      isLoading.value = false;
    }
    return null;
  }

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
  }
}
