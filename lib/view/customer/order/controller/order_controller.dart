import 'package:evola/main.dart';
import 'package:evola/model/order_model/order_history_model.dart';
import 'package:get/get.dart';

import '../../../../services/order_service/order_services.dart';
import '../../../../utils.dart' as utils;

class OrderController extends GetxController {
  List<String> options = ['Active', 'Pending', 'Accepted', 'Completed', 'Cancelled'];
  RxString selectedOption = RxString('Active');
  RxBool isLoading = RxBool(false);
  OrderServices orderServices = OrderServices();
  RxList<OrderHistoryModel> orderHistoryList = <OrderHistoryModel>[].obs;

  RxList<OrderHistoryModel> filteredOrderList = <OrderHistoryModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    fetchOrderHistory();
    everAll([selectedOption, orderHistoryList], (_) {
      filterOrders();
    });
  }

  Future<void> fetchOrderHistory() async {
    try {
      isLoading.value = true;

      final result = await orderServices.getOrderHistory();

      if (result.data != null) {
        orderHistoryList.assignAll(result.data ?? []);
        print(result.data);
        filterOrders();
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    }finally {
      isLoading.value = false;
    }
  }

  Future<void> sentSellerMessage() async {

  }

  void filterOrders() {
    final selected = selectedOption.value;

    filteredOrderList.assignAll(
      orderHistoryList.where((order) {
        return order.status == selected;
      }).toList(),
    );
  }
}
