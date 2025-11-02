
import 'package:evola/model/service_model.dart';
import 'package:evola/services/saved_service.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;
import '../../home/controller/homeTabController.dart';

class FavouriteController extends GetxController {
  final SavedService savedService = SavedService();
  RxList<ModelService> savedServiceList = <ModelService>[].obs;
  RxBool isLoading = RxBool(false);



  Future<void> fetchFavService() async {
    try {
      isLoading.value = true;

      final result = await savedService.getSavedService();

      if(result.isNotEmpty) {
        savedServiceList.assignAll(result);

        refresh();
      } else {
        print(result.length);
      }
    }catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeSaved(int serviceId) async {
    try {
      isLoading.value = true;

      final result = await savedService.removeSavedService(serviceId);

      if(result.data == true) {
        savedServiceList.removeWhere((e) => e.id == serviceId);
      } else {
        utils.showCustomToast(
          text: result.error!,
        );
      }
    }catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onInit() {
    super.onInit();
    fetchFavService();
  }
}