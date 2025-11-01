import 'dart:convert';

import 'package:evola/model/home/service_deails_model.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';
import 'package:flutter/material.dart';

class HomeSectionApi {
  
  /// Get All Services
  Future<ApiResponse<List<ServicesModel>>> getServices() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/site/service/list',
        showFloatingError: false,
        needAuth: true,
      );

      if(response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 204){
        final List<dynamic> json = response.data;
        final List<ServicesModel> data = json.map((e) => ServicesModel.fromJson(e)).toList();

        return ApiResponse.success(data);
      } else {
        final decoded = jsonDecode(response.error ?? 'something went wrong');
        String emailError = decoded['message'] ?? 'Unknown error';

        return ApiResponse.error(emailError);
      }
    } catch (e) {
      print(e);
      throw e;
    }
  }

  /// Get Service Details
  Future<ApiResponse<ServicesDetailsModel>> getServiceDetails(int serviceId) async {
    try {
      final response = await CustomHttp.get(
        endpoint: 'site/service/details/$serviceId',
        showFloatingError: false,
        needAuth: true,
      );

      if(response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 204){
        final json = response.data;
        final data = ServicesDetailsModel.fromJson(json);

        return ApiResponse.success(data);
      } else {
        final decoded = jsonDecode(response.error ?? 'something went wrong');
        String emailError = decoded['message'] ?? 'Unknown error';

        return ApiResponse.error(emailError);
      }
    } catch (e) {
      print(e);
      throw e;
    }
  }
  
  /// Category wise Services
  // Future<ApiResponse<List<ServicesModel>>> categoryWiseServices(String category, min) async {
  //   final response = await CustomHttp.get(endpoint: '/site/service/list?category=makeover');
  //
  // }

  // /// Search category and services
  // Future<ApiResponse<List<ServicesModel>>> SearchCategoryServices() async {
  //
  // }
}
