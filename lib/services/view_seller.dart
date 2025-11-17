import 'dart:convert';

import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';
import 'package:evola/view/service/model/view_seller_model.dart';

class ViewSeller {
  Future<ApiResponse<ViewSellerDetailsModel>> viewSeller(
    int sellerId,
  ) async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/user/view-seller/$sellerId',
        showFloatingError: false,
        needAuth: true,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final json = response.data;
        final data = ViewSellerDetailsModel.fromJson(json);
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
