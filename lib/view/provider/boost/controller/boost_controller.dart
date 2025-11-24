
import 'package:evola/view/provider/api_services/boost_service/boost_service.dart';
import 'package:evola/view/provider/boost/model/boost_list_model.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../utils.dart' as utils;

class BoostController extends GetxController {
  BoostService boostService = BoostService();
  RxList<BoostPlanModel> boostPlanList = <BoostPlanModel>[].obs;

  RxString selectedMethod = RxString('Stripe');
  RxList<String> paymentOptions = ['Stripe', 'Paypal'].obs;
  RxBool isLoading = RxBool(false);

  Future<void> fetchBoostPlan() async {
    final response = await boostService.getBoostPlan();

    if(response.data != null){
      boostPlanList.assignAll(response.data ?? []);
    }else {
      print(response.error);
    }
  }


  Future<void> getPaymentUrl(int planId, int serviceId) async {
    isLoading.value = true;
    final result = await boostService.getBoostPayment(planId, serviceId);

    if(result.data != null) {
      await launchUrl(Uri.parse(result.data!.checkoutUrl));
      isLoading.value = false;
    } else {
      isLoading.value = false;
      utils.showCustomToast(text: result.error!);
    }
  }
}