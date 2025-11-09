import 'dart:convert';
import 'dart:io';
import 'package:evola/model/personalizarion/ProfileInfo.dart';
import 'package:evola/model/personalizarion/payment_history_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';
import 'package:http/http.dart' as http;

class ProfileAuth {
  Future<ProfileInfo?> fetchProfile(String token) async {
    final response = await CustomHttp.get(
      endpoint: '/api/user/retrieve',
      showFloatingError: false,
      needAuth: true,
    );

    if (response.statusCode == 200 ||
        response.statusCode == 204 ||
        response.statusCode == 201) {
      final data = ProfileInfo.fromJson(response.data);
      return data;
    } else {
      return null;
    }
  }

  Future<ApiResponse<String>?> uploadProImage(File image) async {
    try {
      final multipartFile = await http.MultipartFile.fromPath(
        'photo',
        image.path,
      );

      final response = await CustomHttp.multipart(
        endpoint: '/user/upload-profile-photo',
        method: CommonCustomMethods.POST,
        files: [multipartFile],
      );

      if (response.statusCode == 200 ||
          response.statusCode == 204 ||
          response.statusCode == 201) {
        final json = jsonDecode(response.data);
        final photoUrl = json['photo'];
        return ApiResponse.success(photoUrl);
      } else {
        final json = jsonDecode(response.data);
        final error = json['error'];
        return ApiResponse.error(error);
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<bool> updateNumber(String token, String number) async {
    final response = await CustomHttp.put(
      endpoint: '/user/update',
      headers: {'Authorization': 'Bearer $token'},
      body: {'phone_number': number},
      showFloatingError: false,
      needAuth: true,
    );
    if (response.statusCode == 200 ||
        response.error != null ||
        response.statusCode == 201) {
      return true;
    } else {
      return false;
    }
  }

  Future<ApiResponse<bool>> changePassword(
    String token,
    String oldPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    final response = await CustomHttp.post(
      endpoint: '/auth/change-password',
      body: {
        'old_password': oldPassword,
        'new_password': newPassword,
        'confirm_password': confirmPassword,
      },
      showFloatingError: false,
      needAuth: true,
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201 ||
        response.statusCode == 204) {
      return ApiResponse(success: true);
    } else {
      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }

  Future<ApiResponse<bool>> updateName(String token, String name) async {
    final response = await CustomHttp.put(
      endpoint: '/user/update',
      // headers: {'Authorization': 'Bearer $token'},
      body: {'full_name': name},
      showFloatingError: false,
      needAuth: true,
    );
    if (response.statusCode == 200 ||
        response.error != null ||
        response.statusCode == 201) {
      return ApiResponse.success(true);
    } else {
      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }

  Future<List<PaymentHistoryModel>> getPaymentHistory(String token) async {
    final response = await CustomHttp.get(
      endpoint: '/api/user/payment-history',
      needAuth: true,
      headers: {'Authorization': 'Bearer $token'},
      showFloatingError: false,
    );

    if (response.statusCode == 200 ||
        response.error != null ||
        response.statusCode == 201) {
      final List<dynamic> json = response.data;
      final List<PaymentHistoryModel> paymentHistoryList = json
          .map((e) => PaymentHistoryModel.fromJson(e))
          .toList();
      return paymentHistoryList;
    } else {
      print(response.error);
      return [];
    }
  }
}
