import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class AppHelper {
  const AppHelper._internal();

  static const instance = AppHelper._internal();

  Future<String?> getRole() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('selected_role');
  }

  Future<bool> setRole(String role) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setString('selected_role', role);
  }

  Future<void> clearToken() async {
    final pref = await SharedPreferences.getInstance();
    await pref.clear();
  }

  Future<String> getEmail() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('email') ?? '';
  }

  Future<String> getName() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('name') ?? '';
  }

  Future<bool> setUserId(int id) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setInt('user_id', id);
  }

  Future<int?> getUserId() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getInt('user_id');
  }

  Future<bool> setAccessToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setString('access_token', token);
  }

  Future<String?> getAccessToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('access_token');
  }

  Future<bool> setRefToken(String refresh_token) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setString('refresh_token', refresh_token);
  }

  Future<String?>getRefToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('refresh_token');
  }

  Future<bool> setSecretKey(String secretKey) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setString('secret_key', secretKey);
  }

  Future<String?> getSecretKey() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('secret_key');
  }

  Future<bool> setTokenValidity(int tokenValidity) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setInt('access_token_valid_till', tokenValidity);
  }

  Future<int?> getTokenValidity() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getInt('access_token_valid_till');
  }

  Future<bool> clearAllPrefValue() async {
    final pref = await SharedPreferences.getInstance();
    try {
      pref.clear();
      return true;
    } catch (e) {
      return false;
    }
  }
}


// log('api token : $token');
// final response = await http.get(
// Uri.parse('${AppCredentials.domain}/api/user/retrieve'),
// headers: {
// 'Content_Type' : 'application/json',
// 'Authorization' : 'Bearer $token'
// }
// );
//
// if(response.statusCode == 200 || response.statusCode == 204 || response.statusCode == 201) {
// final json = jsonDecode(response.body);
// final data = ProfileInfo.fromJson(json);
// return ApiResponse.success(data);
// } else {
// print(response.statusCode);
// final json = jsonDecode(response.body);
// final error = json['message'];
//
// return ApiResponse.error(error);
// }

