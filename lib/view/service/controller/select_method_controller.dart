
import 'package:evola/services/payment/payment_service.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils.dart' as utils;

class SelectPaymentController extends GetxController {

  PaymentService paymentService = PaymentService();

  RxString selectedMethod = RxString('Stripe');
  RxList<String> paymentOptions = ['Stripe', 'Paypal'].obs;
  RxBool isLoading = RxBool(false);

  Future<void> getPaymentUrl(int orderId) async {
    isLoading.value = true;
    final result = await paymentService.getPaymentUrl(orderId, selectedMethod.value);

    if(result.data != null) {
      //TODO : Launch url
      await launchUrl(Uri.parse(result.data!.checkoutUrl));
      isLoading.value = false;
    } else {
      isLoading.value = false;
      utils.showCustomToast(text: result.error!);
    }
  }
}