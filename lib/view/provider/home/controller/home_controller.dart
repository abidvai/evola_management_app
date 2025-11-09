import 'package:evola/view/provider/home/model/provider_analysis_model.dart';
import 'package:evola/view/provider/services/home_service.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;

class HomeController extends GetxController {
  ProviderHomeService homeService = ProviderHomeService();
  Rxn<ProviderAnalyticsModel> analytics = Rxn<ProviderAnalyticsModel>(null);
  RxBool isLoading = RxBool(false);

  Future<void> fetchAnalytics() async {
    try {
      isLoading.value = true;
      final result = await homeService.fetchAnalytics();

      if (result.data != null) {
        analytics.value = result.data;
      } else {
        utils.showCustomToast(
          text: result.error ?? 'error while fetching data!',
        );
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchAnalytics();
  }
}
