import 'dart:convert';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';
import 'package:evola/view/provider/home/model/provider_analysis_model.dart';
import 'package:evola/view/provider/home/model/provider_service_list_model.dart';

class ProviderHomeService {
  Future<ApiResponse<ProviderAnalyticsModel?>> fetchAnalytics() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/seller/dashboard/analytics',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final data = ProviderAnalyticsModel.fromJson(response.data);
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

  Future<ApiResponse<List<ProviderServiceList>>> fetchServices() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/service/list',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<ProviderServiceList> data = json
            .map((e) => ProviderServiceList.fromJson(e))
            .toList();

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
}
