import 'dart:io';

import 'package:evola/model/personalizarion/ProfileInfo.dart';
import 'package:evola/services/auth_service/auth_api.dart';
import 'package:evola/utils.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

class ProfileAuth {
  Future<ProfileInfo?> fetchProfile(String token) async {
    final response = await CustomHttp.get(
      endpoint: '/api/user/retrieve',
      showFloatingError: true,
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

  // Future<bool> uploadProImage(File image) async {
  // final multipartFile = http.MultipartFile(
  // 'image',
  // filename: basename(image.path),
  // );

  // response = await CustomHttp.multipart(
  //  endpoint: '/user/upload-profile-photo',
  //  method: CommonCustomMethods.POST,
  // files: [multipartFile],
  // );

  // if (response.statusCode == 201 || response.statusCode == 204) {
  //   return true;
  // } else {
  //   return false;
  // }
  // }

  Future<bool> updateNumber(String token, String number) async {
    final response = await CustomHttp.post(
      endpoint: '/user/update',
      headers: {'Authorization': 'Bearer $token'},
      body: {'phone_number': number},
      showFloatingError: false,
      needAuth: true
    );
    if (response.statusCode == 200 || response.error != null) {
      return true;
    } else {
      return false;
    }
  }
}
