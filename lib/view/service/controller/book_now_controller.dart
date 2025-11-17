import 'package:evola/routes.dart';
import 'package:evola/services/order_service/book_now_service.dart';
import 'package:evola/view/customer/order/controller/order_controller.dart';
import 'package:evola/view/service/controller/service_detail_controller.dart';
import 'package:evola/view/service/model/book_now_model.dart';
import 'package:get/get.dart';

import '../../../utils.dart' as utils;

class BookNowController extends GetxController {
  final BookNowService bookNowService = BookNowService();
  final OrderController orderController = Get.find<OrderController>();
  final RxBool isLoading = RxBool(false);
  final Rxn<BookNowModel> bookNow = Rxn(null);


  Future<void> serviceBooking(
    int serviceId,
    List<int> additionalIds,
    String eventTime,
    String eventDate,
    String eventLocation,
  ) async {
    try {
      isLoading.value = true;

      final result = await bookNowService.bookNowService(
        serviceId,
        additionalIds,
        eventTime,
        eventDate,
        eventLocation,
      );

      if (result.data != null) {
        bookNow.value = result.data;
        orderController.fetchOrderHistory();
        myRoutes.go(CustomRouts.orderConfirm);
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    }finally {
      isLoading.value = false;
    }
  }
}
