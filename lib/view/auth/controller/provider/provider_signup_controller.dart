import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../utils.dart' as utils;

class ProviderSignupController extends GetxController {
  final TextEditingController nameController = TextEditingController(
    text: 'abid',
  );
  final TextEditingController emailController = TextEditingController(
    text: 'abid@gmail.com',
  );
  final TextEditingController passwordController = TextEditingController(
    text: '1660',
  );

  RxBool isTermedAgreed = RxBool(false);
  RxBool isLoading = RxBool(false);

  var nameError = RxnString();
  var emailError = RxnString();
  var passwordError = RxnString();
  var rePasswordError = RxnString();

  Future<void> signup(String name, String email, String password, String repass) async {
    final role = await AppHelper.instance.getRole();

    try {
      if (nameController.text.isEmpty) {
        nameError.value = '* Please enter your name';
        return;
      }

      if (emailController.text.isEmpty) {
        emailError.value = '* Please enter your email address';
        return;
      }

      if (!utils.isValidEmail(emailController.text)) {
        emailError.value = '* Please enter a valid email address';
        return;
      }

      if (passwordController.text.isEmpty) {
        passwordError.value = '* Enter your password';
        return;
      }
      if (passwordController.text.length < 6) {
        passwordError.value = '* password should be greater than 6';
        return;
      }

      if (isTermedAgreed.value != true) {
        utils.showCustomToast(
          text: 'Please agree to the terms and conditions to continue',
        );
        return;
      }

      isLoading.value = true;

      if (role == null) return;

    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}