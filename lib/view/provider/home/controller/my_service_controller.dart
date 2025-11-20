import 'package:evola/view/provider/api_services/service_customization.dart';
import 'package:evola/view/provider/home/model/provider_service_model.dart';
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

  RxList<ProviderServiceModel> providerServiceList =
      <ProviderServiceModel>[].obs;
  RxList<ProviderServiceModel> filteredServiceList =
      <ProviderServiceModel>[].obs;

  RxList<ProviderServiceModel> approvedServiceList =
      <ProviderServiceModel>[].obs;

  void toggleEditable(int serviceId) {
    if (selectedServiceId.value == serviceId) {
      isEditable.value = !isEditable.value;
    } else {
      selectedServiceId.value = serviceId;
      isEditable.value = true;
    }
  }

  Future<void> fetchProviderService() async {
    try {
      isLoading.value = true;
      final result = await providerHomeService.fetchServices();

      if (result.data!.isNotEmpty) {
        providerServiceList.assignAll(result.data!);
      } else {}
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

      // providerServiceList.removeWhere((e) => e.id == serviceId);

      if (result.data!) {
        fetchProviderService();
        refresh();
      } else {}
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

  void approvedService() {
    approvedServiceList.assignAll(
      providerServiceList.where((service) {
        return service.status == 'Approved';
      }),
    );
  }

  @override
  void onInit() {
    super.onInit();
    fetchProviderService();

    everAll([selectedOption, providerServiceList], (_) {
      filteredService();
    });

    ever(providerServiceList, (_) {
      approvedService();
    });
  }
}
