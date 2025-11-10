import 'package:evola/view/provider/api_services/service_customization.dart';
import 'package:evola/view/provider/home/model/provider_service_list_model.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;
import '../../api_services/home_service.dart';

class MyServiceController extends GetxController {
  ProviderHomeService providerHomeService = ProviderHomeService();
  ServiceCustomization serviceCustomization = ServiceCustomization();

  List<String> options = ['Pending', 'Approved', 'Suspended', 'Declined'];
  RxString selectedOption = RxString('Pending');
  RxBool isLoading = RxBool(false);
  RxBool isEditable = RxBool(false);
  RxInt selectedServiceId = (-1).obs;

  RxList<ProviderServiceList> providerServiceList = <ProviderServiceList>[].obs;
  RxList<ProviderServiceList> filteredServiceList = <ProviderServiceList>[].obs;

  void toggleEditable(int serviceId) {
    if (selectedServiceId.value == serviceId) {
      isEditable.value = !isEditable.value;
    } else {
      selectedServiceId.value = serviceId;
      isEditable.value = true;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchProviderService();

    everAll([selectedOption, providerServiceList], (_) {
      filteredService();
    });
  }

  Future<void> fetchProviderService() async {
    try {
      isLoading.value = true;
      final result = await providerHomeService.fetchServices();

      if (result.data!.isNotEmpty) {
        providerServiceList.assignAll(result.data!);
      } else {
        // utils.showCustomToast(
        //   text: result.error ?? 'error while fetching data!',
        // );
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeService(int serviceId) async {
    try {
      isLoading.value = true;
      final result = await serviceCustomization.deleteService(serviceId);

      if (result.data!) {
        // int index = providerServiceList.indexWhere((e) => e.id == serviceId);
        // providerServiceList.removeAt(index);
        //
        fetchProviderService();
      } else {
        // utils.showCustomToast(
        //   text: result.error ?? 'error while fetching data!',
        // );
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void filteredService() {
    final selected = selectedOption.value;

    filteredServiceList.assignAll(
      providerServiceList.where((service) {
        return service.status == selected;
      }),
    );
  }
}
