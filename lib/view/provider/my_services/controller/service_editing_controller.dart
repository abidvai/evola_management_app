import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/api_services/service_customization.dart';
import 'package:evola/view/provider/home/controller/provider_home_controller.dart';
import 'package:evola/view/provider/home/controller/my_service_controller.dart';
import 'package:evola/view/provider/home/model/provider_service_model.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;
import '../model/edit_service_request.dart';

class ServiceEditingController extends GetxController {
  ServiceCustomization serviceCustomization = ServiceCustomization();
  HomeController homeController = Get.put(HomeController());
  MyServiceController myServiceController = Get.find<MyServiceController>();

  RxBool isLoading = RxBool(false);

  Future<void> editService(EditServiceRequest data, int id) async {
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
        myRoutes.go(CustomRouts.myServices);
        myServiceController.fetchProviderService();
        homeController.fetchAnalytics();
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
