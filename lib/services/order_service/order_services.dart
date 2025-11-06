import 'dart:convert';

import 'package:evola/model/order_model/order_history_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

class OrderServices {
  Future<ApiResponse<List<OrderHistoryModel>>> getOrderHistory() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/user/order-history',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<OrderHistoryModel> data = json
            .map((e) => OrderHistoryModel.fromJson(e))
            .toList();

        return ApiResponse.success(data);
      } else {
        final json = response.error!;
        final error = jsonDecode(json);

        return ApiResponse.error(error);
      }
    } catch (e) {
      throw e;
    }
  }
}
