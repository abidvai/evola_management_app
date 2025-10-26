import 'dart:convert';

import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/model/auth/loginModel.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/services/endpoints/endPoints.dart';
import 'package:evola/utils.dart';

class AuthService {
  /// ------------------------- signup --------------------------------- ///
  Future<ApiResponse<bool>> signup(
    String name,
    String email,
    String password,
    String rePass,
    String role,
  ) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.signup,
      body: {
        'full_name': name,
        'email_address': email,
        'password': password,
        'confirm_password': rePass,
        'role': role,
      },
      needAuth: false,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      print(response.data);
      await AppHelper.instance.setUserId(response.data['user_id']);
      return ApiResponse.success(true);
    } else {
      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }

  /// ------------------------- signup Email verification --------------------------------- ///
  Future<ApiResponse<LoginModel>> verifyEmailSign(
    String verification_code,
    int user_id,
  ) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.verifyEmailSignup,
      body: {'user_id': user_id, 'verification_code': verification_code},
      needAuth: false,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      AppHelper.instance.setAccessToken(response.data['access_token']);
      AppHelper.instance.setAccessToken(response.data['refresh_token']);

      final loginModel = LoginModel.fromJson(response.data);
      return ApiResponse.success(loginModel);
    } else {
      return ApiResponse.error(response.error ?? 'something went wrong');
    }
  }

  /// ------------------------- signIn   --------------------------------- ///
  Future<ApiResponse<LoginModel>> signIn(String email, String password) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.signIn,
      body: {'email_address': email, 'password': password},
      needAuth: false,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      AppHelper.instance.setAccessToken(response.data['access_token']);
      AppHelper.instance.setAccessToken(response.data['refresh_token']);

      final loginModel = LoginModel.fromJson(response.data);
      return ApiResponse.success(loginModel);
    } else {
      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }

  /// ------------------------- forget password or reset password   --------------------------------- ///
  Future<ApiResponse<bool>> ForgetPassEmail(String email) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.enterEmail,
      body: {'email_address': email},
      needAuth: false,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return ApiResponse.success(true);
    } else {
      await AppHelper.instance.setUserId(response.data['user_id']);

      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }

  /// ------------------------- forget password verification --------------------------------- ///
  Future<ApiResponse<bool>> resetPassEmailVerify(
    String verification_code,
    int user_id,
  ) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.verifyEmailSignup,
      body: {'user_id': user_id, 'verification_code': verification_code},
      needAuth: false,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      AppHelper.instance.setSecretKey(response.data['secret_key']);
      return ApiResponse(success: true);
    } else {
      return ApiResponse.error(response.error ?? 'something went wrong');
    }
  }

  /// ------------------------- reset Password --------------------------------- ///
  Future<ApiResponse<bool>> resetPass(
    int user_id,
    String secret_key,
    String new_password,
  ) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.resetPass,
      body: {
        'user_id': user_id,
        'secret_key': secret_key,
        'new_password': new_password,
      },
      needAuth: false,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return ApiResponse(data: true, success: true);
    } else {
      return ApiResponse.error(response.error ?? 'something went wrong');
    }
  }
}
