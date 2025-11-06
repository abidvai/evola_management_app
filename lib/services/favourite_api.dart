import 'package:evola/model/service_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

class FavouriteApi {
  Future<List<SavedServiceModel>> getSavedService() async {
    final response = await CustomHttp.get(
      endpoint: '/api/user/saved-list',
      needAuth: true,
      showFloatingError: false,
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201 ||
        response.statusCode == 204) {
      final List<dynamic> json = response.data;

      final List<SavedServiceModel> data = json
          .map((e) => SavedServiceModel.fromJson(e))
          .toList();
      print(data);
      return data;
    } else {
      return [];
    }
  }

  Future<ApiResponse<bool>> removeSavedService(int serviceId) async {
    final response = await CustomHttp.delete(
      endpoint: '/user/remove-saved-service/$serviceId',
      needAuth: true,
      showFloatingError: false,
    );

    if (response.statusCode == 201 ||
        response.statusCode == 204 ||
        response.statusCode == 200) {
      return ApiResponse.success(true);
    } else {
      final error = response.data;
      final errorMessage = error['message'];
      return ApiResponse.error(errorMessage);
    }
  }

  // /user/save-service

  Future<ApiResponse<bool>> saveService(int id, String title) async {
    final response = await CustomHttp.post(
      endpoint: '/user/save-service',
      needAuth: true,
      showFloatingError: false,
      body: {'list_title': title, 'service_id': id},
    );

    if (response.statusCode == 201 ||
        response.statusCode == 204 ||
        response.statusCode == 200) {
      return ApiResponse.success(true);
    } else {
      final error = response.data;
      final errorMessage = error['message'];
      return ApiResponse.error(errorMessage);
    }
  }
}
