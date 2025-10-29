import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../constants/helper/App_helper.dart';
import '../../../services/personalization.dart';
import '../../../utils.dart' as utils;

class ChangePassController extends GetxController {
  TextEditingController currentPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  var currentError = RxnString();
  var newPassError = RxnString();
  var confirmError = RxnString();

  ProfileAuth profileAuth = ProfileAuth();
  RxBool isLoading = RxBool(false);

  Future<void> changePass(
    String oldPass,
    String newPass,
    String confirmPass,
  ) async {
    try {
      isLoading.value = true;

      if (currentPasswordController.text.isEmpty) {
        currentError.value = '* current password required';
        return;
      }
      if (newPasswordController.text.isEmpty) {
        newPassError.value = '* new password required';
        return;
      }
      if (newPasswordController.text.length < 6) {
        newPassError.value = '*password should be greater than 6';
        return;
      }
      if (newPasswordController.text.trim().toString() !=
          confirmPasswordController.text.trim().toString()) {
        confirmError.value = '* Password not matched';
        return;
      }
      final token = await AppHelper.instance.getAccessToken();
      if (token == null) return;

      final resul = await profileAuth.changePassword(
        token,
        oldPass,
        newPass,
        confirmPass,
      );
      log(resul.toString());
      if (resul == true) {
        utils.showCustomToast(
          text: 'password changed',
          toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
        );
      } else {
        utils.showCustomToast(text: resul.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
  }
}
