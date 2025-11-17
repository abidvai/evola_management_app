import 'dart:convert';

import 'package:evola/utils.dart';
import 'package:evola/view/provider/order/model/order_Status_change.dart';

import '../../../services/api_response.dart';
import '../order/model/provider_order_list.dart';

class ProviderOrderService {
  Future<ApiResponse<List<ProviderOrderList>>> fetchOrderList() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/seller/order/list',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<ProviderOrderList> data = json
            .map((e) => ProviderOrderList.fromJson(e))
            .toList();

        return ApiResponse.success(data);
      } else {
        final json = jsonDecode(response.error!);
        final error = json['message'];
        return ApiResponse.error(error);
      }
    } catch (e) {
      print(e);
      return ApiResponse(success: false);
    }
  }

  Future<ApiResponse<OrderStatusChange>> orderAcceptReject(int id, String status) async {

    try {
      final response = await CustomHttp.put(
        endpoint: '/seller/order/update-status/$id',
        body: {
          'status' : status
        },
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final json = response.data;
        final data = OrderStatusChange.fromJson(json);

        return ApiResponse.success(data);
      } else {
        final json = jsonDecode(response.error!);
        final error = json['message'];

        return ApiResponse.error(error);
      }
    } catch (e) {
      print(e);
      return ApiResponse.error('Something went wrong');
    }
  }
}
