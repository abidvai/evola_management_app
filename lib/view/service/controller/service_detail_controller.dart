import 'dart:ffi';

import 'package:get/get.dart';

import '../../../model/home/service_deails_model.dart';
import '../../../services/home/home_section_api.dart';
import '../../../utils.dart' as utils;

class ServiceDetailsController extends GetxController {
  final int serviceId;

  ServiceDetailsController({required this.serviceId});


  RxBool isLoading = RxBool(false);
  final homeApi = HomeSectionApi();
  Rxn<ServicesDetailsModel> serviceDetails = Rxn(null);

  RxList<int> selectedAdditionalIds = <int>[].obs;

  bool isSelected(int id) => selectedAdditionalIds.contains(id);

  void toggleSelection(int id) {
    if (isSelected(id)) {
      selectedAdditionalIds.remove(id);
    } else {
      selectedAdditionalIds.add(id);
    }
  }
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
