import 'dart:convert';

import 'package:evola/model/home/services_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

class SearchService {
  Future<ApiResponse<List<ServicesModel>>> searchFeature(String query) async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/site/search?keyword=$query',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 201 ||
          response.statusCode == 200 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<ServicesModel> data = json
            .map((e) => ServicesModel.fromJson(e))
            .toList();

        return ApiResponse.success(data);
      } else {
        final decoded = jsonDecode(response.error ?? 'something went wrong');
        String emailError = decoded['message'] ?? 'Unknown error';

        return ApiResponse.error(emailError);
      }
    } catch(e) {
      print(e);
      throw e;
    }
  }
}
