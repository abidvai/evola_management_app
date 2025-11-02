import 'package:evola/model/home/services_model.dart';
import 'package:evola/model/services/category_list_model.dart';
import 'package:evola/services/services_api.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;

class ServiceTabController extends GetxController {
  ServiceSectionApi serviceSectionApi = ServiceSectionApi();

  RxBool isLoading = RxBool(false);
  RxList<CategoryListModel> categoryList = <CategoryListModel>[].obs;
  RxList<ServicesModel> servicesList = <ServicesModel>[].obs;

  Future<void> getCategoryList() async {
    try {
      isLoading.value = true;

      final result = await serviceSectionApi.getCategoryList();

      if (result.data != null) {
        categoryList.assignAll(result.data!);
      } else {
        utils.showCustomToast(text: result.error ?? 'Error fetching category');
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<ServicesModel>> getServicesByCategory(String category) async {
    try {
      isLoading.value = true;

      final result = await serviceSectionApi.getServiceByCategory(category);

      if (result.data != null) {
        servicesList.assignAll(result.data!);
        categoryList.refresh();

        return servicesList;
      } else {
        utils.showCustomToast(text: result.error ?? 'Error fetching category');
        return [];
      }
    } catch (e) {
      print(e);
      return [];
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getCategoryList();
  }
}
