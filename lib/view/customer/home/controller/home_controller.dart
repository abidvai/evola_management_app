import 'package:evola/model/home/service_deails_model.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:evola/services/home/home_section_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../services/saved_service.dart';
import '../../../../utils.dart' as utils;
import '../../favorite/controller/favourite_controller.dart';

class HomeController extends GetxController {
  final HomeSectionApi homeApi = HomeSectionApi();
  final SavedService savedService = SavedService();
  final FavouriteController favouriteController =
      Get.find<FavouriteController>();

  final listTitleController = TextEditingController();
  RxBool isVisibleInputField = RxBool(false);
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



  Future<void> saveServices(int id, String title) async {
    try {
      isLoading.value = true;

      final index = serviceList.indexWhere((e) => e.id == id);
      // if(index != -1) {
      //   serviceList[index].sa = !(serviceList[index].savedAsFavourite);
      // }

      final result = await savedService.saveService(id, title);
      favouriteController.fetchFavService();

      if (result.data != true) {
        // if(index != -1) {
        //   serviceList[index].savedAsFavourite = !(serviceList[index].savedAsFavourite);
        // }
      } else {
        utils.showCustomToast(text: result.error!);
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
