import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/model/personalizarion/payment_history_model.dart';
import 'package:evola/services/personalization.dart';
import 'package:get/get.dart';

class PaymentHistoryController extends GetxController {
  ProfileAuth profileAuth = ProfileAuth();
  RxBool isLoading = RxBool(false);
  RxList<PaymentHistoryModel> paymentHistory = <PaymentHistoryModel>[].obs;

  Future<void> fetchPaymentHistory() async {
    try {
      isLoading.value = true;

      final token = await AppHelper.instance.getAccessToken();
      if (token == null) return;

      final result = await profileAuth.getPaymentHistory(token);

      if (result.isNotEmpty) {
        paymentHistory.assignAll(result);
      } else {
        print('Something went wrong from fetching payment history');
      }
    } catch(e) {
      print(e);
    }finally {
      isLoading.value = false;
    }
  }
}
