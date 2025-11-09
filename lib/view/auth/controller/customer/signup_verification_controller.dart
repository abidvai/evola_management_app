import 'dart:async';

import 'package:evola/routes.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/services/auth_service/auth_api.dart';
import 'package:get/get.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../utils.dart' as utils;

class signupVerificationController extends GetxController {
  String? otp;
  RxBool canSendCodeAgain = RxBool(false);
  RxInt secondCounter = 59.obs;
  RxInt minuteCounter = 1.obs;


  Timer? _timer;
  RxBool isLoading = RxBool(false);

  AuthService authService = AuthService();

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

  Future<void> verifyOtp(String otp) async {
    try {
      isLoading.value = true;

      final userId = await AppHelper.instance.getUserId();

      if (userId == null) return;

      await authService.verifyEmailSign(otp, userId).then((value) {
        if(value.data != null) {
          if(value.data?.role == 'Buyer'){
            myRoutes.go(CustomRouts.customerHome);
          } else if(value.data?.role == 'Seller') {
            myRoutes.go(CustomRouts.selectProviderType);
          }

        } else {
          utils.showCustomToast(
            text: value.error!,
            toastType: utils.ToastTypesInfo(utils.ToastTypes.error),
          );
        }
      });
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }
}
