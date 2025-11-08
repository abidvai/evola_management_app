import 'package:evola/view/provider/model/provider_service_list_model.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;
import '../../services/home_service.dart';

class MyServiceController extends GetxController {
  ProviderHomeService providerHomeService = ProviderHomeService();

  List<String> options = ['Pending', 'Approved', 'Suspended', 'Declined'];
  RxString selectedOption = RxString('Pending');
  RxBool isLoading = RxBool(false);
  RxList<ProviderServiceList> providerServiceList = <ProviderServiceList>[].obs;
  RxList<ProviderServiceList> filteredServiceList = <ProviderServiceList>[].obs;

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
        utils.showCustomToast(
          text: result.error ?? 'error while fetching data!',
        );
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
