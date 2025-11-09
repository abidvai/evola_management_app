

import 'dart:convert';

import 'package:evola/utils.dart';

import '../../../../model/services/category_list_model.dart';
import '../../../../services/api_response.dart';

class SignupService {

  // Future<void> completeProfile() async {
  //   try {
  //     final multipartFile = await http.MultipartFile.fromPath(
  //       'photo',
  //       image.path,
  //     );
  //
  //     final response = await CustomHttp.multipart(
  //       endpoint: '/user/upload-profile-photo',
  //       method: CommonCustomMethods.POST,
  //       files: [multipartFile],
  //     );
  //
  //     if (response.statusCode == 200 ||
  //         response.statusCode == 204 ||
  //         response.statusCode == 201) {
  //       final json = jsonDecode(response.data);
  //       final photoUrl = json['photo'];
  //       return ApiResponse.success(photoUrl);
  //     } else {
  //       final json = jsonDecode(response.data);
  //       final error = json['error'];
  //       return ApiResponse.error(error);
  //     }
  //   }catch (e) {
  //     print(e);
  //   }
  // }

  Future<ApiResponse<List<CategoryListModel>>> getCategory() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/site/category/list',
        needAuth: false,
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
}