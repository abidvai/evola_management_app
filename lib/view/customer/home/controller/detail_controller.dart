import 'package:evola/services/home/home_section_api.dart';
import 'package:get/get.dart';

import '../../../../model/home/service_deails_model.dart';
import '../../../../utils.dart' as utils;

class ServiceDetailsController extends GetxController {
  final int serviceId;

  ServiceDetailsController({required this.serviceId});


  RxBool isLoading = RxBool(false);
  final homeApi = HomeSectionApi();
  Rxn<ServicesDetailsModel> serviceDetails = Rxn(null);

  @override
  void onInit() {
    super.onInit();
    fetchServiceDetails(serviceId);
  }

  Future<void> fetchServiceDetails(serviceId) async {
    try {
      isLoading.value = true;

      final result = await homeApi.getServiceDetails(serviceId);

      if (result.data != null) {
        serviceDetails.value = result.data;
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
