
import 'package:evola/model/service_model.dart';
import 'package:evola/services/saved_service.dart';
import 'package:get/get.dart';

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
        print('#########################  ------------- >  error');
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