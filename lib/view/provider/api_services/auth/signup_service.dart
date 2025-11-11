import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import 'package:evola/utils.dart';
import 'package:path/path.dart';
import '../../../auth/provider/model/signup_completed_model.dart';
import '../../../../model/services/category_list_model.dart';
import '../../../../services/api_response.dart';

class SignupService {

  Future<ApiResponse<SignupCompletedModel>> completeSellerProfile({
    required String bearerToken,
    required String userType,
    required String teamSize,
    required File? photoFile,
    required File? coverPhotoFile,
    required Map<String, dynamic> information,
    required Map<String, dynamic> workDetails,
    required List<File> attachments,
  }) async {
    try {
      var uri = Uri.parse(
        'http://10.10.12.10:3000/api/seller/profile/complete',
      );
      var request = http.MultipartRequest('POST', uri);

      request.headers['Authorization'] = 'Bearer $bearerToken';

      request.fields['user_type'] = userType;
      request.fields['team_size'] = teamSize;

      // Add JSON fields as strings
      if (((information['name'] ?? '') as String).isNotEmpty ||
          ((information['description'] ?? '') as String).isNotEmpty) {
        request.fields['information'] = jsonEncode(information);
      }
      if (((workDetails['category'] ?? '') as String).isNotEmpty ||
          ((workDetails['experience'] ?? '') as String).isNotEmpty) {
        request.fields['work_details'] = jsonEncode(workDetails);
      }

      if (photoFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'photo',
            photoFile.path,
            filename: basename(photoFile.path),
          ),
        );
      }

      if (coverPhotoFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'cover_photo',
            coverPhotoFile.path,
            filename: basename(coverPhotoFile.path),
          ),
        );
      }

      for (var attachment in attachments) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'attachments',
            attachment.path,
            filename: basename(attachment.path),
          ),
        );
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('Success: ${response.body}');
        final json = jsonDecode(response.body);
        final data = SignupCompletedModel.fromJson(json);
        return ApiResponse.success(data);
      } else {
        print('Error: ${response.statusCode}');
        print('Response: ${response.body}');
        throw Exception('Failed to complete profile: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e');
      rethrow;
    }
  }

  Future<ApiResponse<List<CategoryListModel>>> getCategory() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/site/category/list',
        needAuth: false,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<CategoryListModel> data = json
            .map((e) => CategoryListModel.fromJson(e))
            .toList();

        return ApiResponse.success(data);
      } else {
        return ApiResponse.error(response.error!);
      }
    } catch (e) {
      print(e);
      throw e;
    }
  }
}
