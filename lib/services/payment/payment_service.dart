import 'dart:convert';

import 'package:evola/model/services/Payment_url_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

class PaymentService {
  Future<ApiResponse<PaymentUrlModel>> getPaymentUrl(
    int orderId,
    String payment_method_type,
  ) async {
    try {
      final response = await CustomHttp.post(
        endpoint: '/user/checkout',
        showFloatingError: false,
        needAuth: true,
        body: {'order_id': orderId, 'payment_method_type': payment_method_type},
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final json = response.data;
        final url = PaymentUrlModel.fromJson(json);

        return ApiResponse.success(url);
      } else {
        final jsonError = jsonDecode(response.error!);
        final error = jsonError['message'];

        return ApiResponse.error(error);
      }
    } catch (e) {
      print(e);
      return ApiResponse.error('Something went wrong');
    }
  }
}
