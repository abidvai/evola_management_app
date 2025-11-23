import 'dart:convert';
import 'dart:math';

import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/utils.dart';
import '../../model/auth/loginModel.dart';
import '../api_response.dart';
import '../endpoints/endPoints.dart';

class AuthService {
  /// ------------------ Refresh token ------------------------------- ///
  Future<void> getRefAccessToken() async {
    final refToken = await AppHelper.instance.getRefToken();
    final response = await CustomHttp.post(
      endpoint: '/auth/refresh',
      needAuth: false,
      body: {'refresh_token': refToken},
    );

    if (response.statusCode == 201 ||
        response.statusCode == 200 ||
        response.statusCode == 204) {
      await AppHelper.instance.setAccessToken('access_token');
    } else {
      print(response.statusCode);
    }
  }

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
      showFloatingError: false,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      await AppHelper.instance.setUserId(response.data['user_id']);
      return ApiResponse.success(true);
    } else {
      final json = jsonDecode(response.error!);
      final errorMessage = json['email_address'];

      return ApiResponse.error(errorMessage!);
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
      showFloatingError: false,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print(' ----------------------- >  ${response.data['access_token']}');


      await AppHelper.instance.setAccessToken(response.data['access_token']);
      await AppHelper.instance.setRefToken(response.data['refresh_token']);
      await AppHelper.instance.setTokenValidity(response.data['access_token_valid_till']);
      await AppHelper.instance.setRole(response.data['role']);

      final token = await AppHelper.instance.getAccessToken();
      print(' ====================================> ${token}');
      
      final loginModel = LoginModel.fromJson(response.data);
      return ApiResponse.success(loginModel);
    } else {
      final json = jsonDecode(response.error!);
      final errorMessage = json['message'];

      return ApiResponse.error(errorMessage!);
    }
  }

  /// ------------------------- signIn   --------------------------------- ///
  Future<ApiResponse<LoginModel>> signIn(String email, String password) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.signIn,
      body: {'email_address': email, 'password': password},
      needAuth: false,
      showFloatingError: false,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      AppHelper.instance.setAccessToken(response.data['access_token']);
      AppHelper.instance.setRefToken(response.data['refresh_token']);
      AppHelper.instance.setTokenValidity(response.data['access_token_valid_till']);
      AppHelper.instance.setUserId(response.data['user_id']);
      AppHelper.instance.setAuthRole(response.data['role']);


      final loginModel = LoginModel.fromJson(response.data);
      return ApiResponse.success(loginModel);
    } else
      try {
        if (response.data != null && response.data.isNotEmpty) {
          final json = jsonDecode(response.error!);
          final errorMessage = json['message'];

          return ApiResponse.error(errorMessage!);
        }
      } catch (e) {
        print("Failed to parse error JSON: $e");
      }

    return ApiResponse.error('Email and password is not matched!');
  }

  /// ------------------------- forget password or reset password   --------------------------------- ///
  Future<ApiResponse<bool>> forgetPassEmail(String email) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.enterEmail,
      body: {'email_address': email},
      needAuth: false,
      showFloatingError: false,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      await AppHelper.instance.setUserId(response.data['user_id']);

      return ApiResponse.success(true);
    } else {
      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }

  /// ------------------------- forget password Email OTP verification --------------------------------- ///
  Future<ApiResponse<bool>> resetPassEmailVerify(
    String verification_code,
    int user_id,
  ) async {
    final response = await CustomHttp.post(
      endpoint: ApiEndPoints.verifyCodeForgotPass,
      body: {'user_id': user_id, 'verification_code': verification_code},
      needAuth: false,
      showFloatingError: false,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      AppHelper.instance.setSecretKey(response.data['secret_key']);
      return ApiResponse(success: true, data: true);
    } else {
      final json = jsonDecode(response.error!);
      final errorMessage = json['message'];

      return ApiResponse.error(errorMessage!);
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
      showFloatingError: false,
    );

    if (response.statusCode == 200 ||
        response.statusCode == 201 ||
        response.statusCode == 204) {
      return ApiResponse(data: true, success: true);
    } else {
      final decoded = jsonDecode(response.error ?? 'something went wrong');
      String emailError = decoded['message'] ?? 'Unknown error';

      return ApiResponse.error(emailError);
    }
  }
}
