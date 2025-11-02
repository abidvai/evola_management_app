import 'dart:convert';

import 'package:evola/model/home/services_model.dart';
import 'package:evola/model/services/category_list_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

class ServiceSectionApi {
  Future<ApiResponse<List<CategoryListModel>>> getCategoryList() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/site/category/list',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 || response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<CategoryListModel> data = json.map((e) => CategoryListModel.fromJson(e)).toList();

        return ApiResponse.success(data);
      } else {
        return ApiResponse.error(response.error!);
      }
    } catch(e) {
      print(e);
      throw e;
    }
  }

  Future<ApiResponse<List<ServicesModel>>> getServiceByCategory(String category) async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/site/service/list?category=$category',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 || response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<ServicesModel> data = json.map((e) => ServicesModel.fromJson(e)).toList();

        return ApiResponse.success(data);
      } else {
        return ApiResponse.error(response.error!);
      }
    } catch(e) {
      print(e);
      throw e;
    }
  }
}
