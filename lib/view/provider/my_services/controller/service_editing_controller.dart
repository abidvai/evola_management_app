import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/api_services/service_customization.dart';
import 'package:evola/view/provider/home/controller/home_controller.dart';
import 'package:evola/view/provider/home/model/provider_service_model.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;

class ServiceEditingController extends GetxController {
  ServiceCustomization serviceCustomization = ServiceCustomization();
  HomeController homeController = Get.put(HomeController());

  RxBool isLoading = RxBool(false);

  Future<void> editService(ServiceCreateRequest data, int id) async {
    try {
      isLoading.value = true;

      final token = await AppHelper.instance.getAccessToken();
      if (token == null) return;

      final result = await serviceCustomization.editService(
        bearerToken: token,
        data: data,
        serviceId: id,
      );

      if (result.data == true) {
        utils.showCustomToast(
          text: 'updated successfully',
          toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
        );
        homeController.fetchAnalytics();
        myRoutes.go(CustomRouts.myServices);
      } else {
        utils.showCustomToast(text: 'updated service failed');
        myRoutes.go(CustomRouts.myServices);
      }
    } catch (e) {
      utils.showCustomToast(text: 'updated service failed');
      myRoutes.go(CustomRouts.myServices);
    } finally {
      isLoading.value = false;
    }
  }
}
