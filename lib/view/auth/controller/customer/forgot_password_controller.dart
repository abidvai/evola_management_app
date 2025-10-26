import 'dart:async';

import 'package:evola/services/auth_service/auth_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../routes.dart';

class ForgotPasswordController extends GetxController {
  String? otp;
  RxBool canSendCodeAgain = RxBool(false);
  RxInt secondCounter = 59.obs;
  RxInt minuteCounter = 1.obs;

  Timer? _timer;
  RxBool isLoading = RxBool(false);
  RxnString emailError = RxnString();
  AuthService authService = AuthService();

  RxnString passwordError = RxnString();
  RxnString confirmPasswordError = RxnString();

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();


  void startTimer() {
    secondCounter.value = 59;
    minuteCounter.value = 1;
    canSendCodeAgain.value = false;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondCounter == 0 && minuteCounter == 0) {
        _timer?.cancel();
        canSendCodeAgain.value = true;
      } else {
        if (secondCounter.value == 0) {
          secondCounter.value = 59;
          minuteCounter.value--;
        } else {
          secondCounter.value--;
        }
      }
    });
  }

  final TextEditingController emailController = TextEditingController(
    text: 'abid1660@gmail.com',
  );

  Future<void> sendCode(String email) async {
    try {
      isLoading.value = true;

      if (emailController.text.isEmpty) {
        emailError.value = '* Please enter your email address';
        return;
      }

      await authService.ForgetPassEmail(email).then((value) {
        if (value.isSuccess) {
          myRoutes.push(CustomRouts.verifyEmail);
        }
      });
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtp(String otp) async {
    try {
      isLoading.value = true;

      final userId = await AppHelper.instance.getUserId();

      if (userId == null) return;

      await authService.resetPassEmailVerify(otp, userId).then((value) {
        if (value.data != null) {
          myRoutes.go(CustomRouts.resetPassword);
        }
      });
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }


  //TODO: Forget Password
  Future<void> resetPass(String new_password) async {
    try {
      isLoading.value = true;

      if (passwordController.text.isEmpty) {
        passwordError.value = '* Enter your password';
        return;
      }
      if (passwordController.text != confirmPasswordController.text) {
        confirmPasswordError.value = '* password not matched';
        return;
      }

      final userId = await AppHelper.instance.getUserId();
      final secretKey = await AppHelper.instance.getSecretKey();

      if (userId == null) return;

      await authService.resetPass(userId, secretKey!, new_password).then((value) {
        if (value.data == true) {
          myRoutes.go(CustomRouts.signIn);
        }
      });
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
