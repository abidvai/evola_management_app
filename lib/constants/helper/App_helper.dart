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

  Future<String?>AccessToken() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('access_token');
  }

  Future<bool> setSecretKey(String secretKey) async {
    final pref = await SharedPreferences.getInstance();
    return pref.setString('secret_key', secretKey);
  }

  Future<String?> getSecretKey() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('secret_key');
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
