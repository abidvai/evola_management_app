
import 'dart:convert';

import '../../../services/api_response.dart';
import '../../../utils.dart';

class ServiceCustomization {

  Future<ApiResponse<bool>> deleteService(int serviceId) async {
    try {
      final response = await CustomHttp.delete(
        endpoint: '/service/delete/$serviceId',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        return ApiResponse.success(true);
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

  Future<void> createService() async {

  }
}