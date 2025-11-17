import 'package:evola/model/home/services_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../services/home/home_section_api.dart';

class HomeTabController extends GetxController {
  final HomeSectionApi homeApi = HomeSectionApi();
  final listTitleController = TextEditingController();
  RxList<ServicesModel> serviceList = <ServicesModel>[].obs;

  RxList<ServicesModel> onlyService = <ServicesModel>[].obs;
  RxList<ServicesModel> eventService = <ServicesModel>[].obs;

  List<String> favTitle = <String>[];
  RxList<bool> isFavTitleSelected = <bool>[].obs;

  RxBool isLoading = RxBool(false);
  RxBool isFav = false.obs;

  Future<void> fetchServices() async {
    try {
      isLoading.value = true;

      final result = await homeApi.getServices();

      if (result.data!.isNotEmpty) {
        serviceList.assignAll(result.data!);
        filterService();
      } else {
        print('Something went wrong');
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void filterService() {
    onlyService.assignAll(
      serviceList.where((item) => item.serviceType == 'Service'),
    );
    eventService.assignAll(
      serviceList.where((item) => item.serviceType == 'Event'),
    );
  }

  @override
  void onInit() {
    super.onInit();
    fetchServices();
    // filterService();
  }
}
