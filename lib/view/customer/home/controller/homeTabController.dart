import 'package:evola/model/home/services_model.dart';
import 'package:evola/services/home/home_section_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../services/favourite_api.dart';
import '../../../../utils.dart' as utils;
import '../../favorite/controller/favourite_controller.dart';

class HomeTabController extends GetxController {
  final HomeSectionApi homeApi = HomeSectionApi();
  final listTitleController = TextEditingController();
  RxList<ServicesModel> serviceList = <ServicesModel>[].obs;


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
      } else {
        print('Something went wrong');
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
    fetchServices();
  }
}
