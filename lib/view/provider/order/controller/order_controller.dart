import 'package:evola/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../utils.dart' as utils;
import '../../api_services/order_service.dart';
import '../model/provider_order_list.dart';
import '../provider_order_screen.dart';

class ProviderOrderController extends GetxController {
  ProviderOrderService orderServices = ProviderOrderService();
  RxList<ProviderOrderList> orderServiceList = <ProviderOrderList>[].obs;
  RxBool isLoading = RxBool(false);

  List<String> options = [
    'Active',
    'Pending',
    'Completed',
    'Accepted',
    'Cancelled',
  ];
  RxString selectedOption = RxString('Active');

  List<ProviderOrderList> get filteredList {
    final selected = selectedOption.value;
    return orderServiceList.where((service) {
      return service.status == selected;
    }).toList();
  }

  Future<void> fetchOrderList() async {
    try {
      isLoading.value = true;
      final result = await orderServices.fetchOrderList();

      if (result.data!.isNotEmpty) {
        orderServiceList.assignAll(result.data!);
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> orderAcceptReject(int id, String status) async {
    try {
      isLoading.value = true;
      final result = await orderServices.orderAcceptReject(id, status);

      if (result.data != null) {
        utils.showCustomToast(
          text: 'Order Accepted',
          toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
        );
        await fetchOrderList();
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchOrderList();
  }
}