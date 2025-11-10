import 'package:get/get.dart';
import '../../../../utils.dart' as utils;
import '../../api_services/order_service.dart';
import '../model/provider_order_list.dart';

class ProviderOrderController extends GetxController {
  ProviderOrderService orderServices = ProviderOrderService();
  RxList<ProviderOrderList> orderServiceList = <ProviderOrderList>[].obs;
  RxBool isLoading = RxBool(false);

  List<String> options = ['Active', 'Req. Pending', 'Completed', 'Canceled'];
  RxString selectedOption = RxString('Active');

  RxList<ProviderOrderList> filteredList = <ProviderOrderList>[].obs;

  Future<void> fetchOrderList() async {
    try {
      isLoading.value = true;
      final result = await orderServices.fetchOrderList();

      if (result.data!.isNotEmpty) {
        orderServiceList.assignAll(result.data!);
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

  void filteredOrder() {
    final selected = selectedOption.value;
    filteredList.assignAll(
      orderServiceList.where((service) {
        return service.status == selected;
      }).toList(),
    );
  }

  @override
  void onInit() {
    super.onInit();
    fetchOrderList();

    everAll([selectedOption, orderServiceList], (_) {
      filteredOrder();
    });
  }
}
