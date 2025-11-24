
import 'dart:convert';

import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

import '../../../../model/services/Payment_url_model.dart';
import '../../boost/model/boost_list_model.dart';

class BoostService {
  Future<ApiResponse<List<BoostPlanModel>>> getBoostPlan() async {
    try {
      final response = await CustomHttp.get(endpoint: '/api/site/boosting-plan/list', needAuth: false, showFloatingError: false);

      if(response.statusCode == 200 ||response.statusCode == 201 || response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<BoostPlanModel> data = json.map((e) => BoostPlanModel.fromJson(e)).toList();

        return ApiResponse.success(data);
      } else {
        final json = jsonDecode(response.error!);
        final error = json['message'];

        return ApiResponse.error(error);
      }
    }catch (e) {
      return ApiResponse.error('Something went wrong');
    }
  }

  Future<ApiResponse<PaymentUrlModel>> getBoostPayment(
      int planId,
      int serviceId,
      ) async {
    try {
      final response = await CustomHttp.post(
        endpoint: '/seller/service/boost',
        showFloatingError: false,
        needAuth: true,
        body: {'plan': planId, 'service': serviceId},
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