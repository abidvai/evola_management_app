

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  String accessToken;
  String refreshToken;
  int accessTokenValidTill;
  int userId;
  String role;

  LoginModel({
    required this.accessToken,
    required this.refreshToken,
    required this.accessTokenValidTill,
    required this.userId,
    required this.role,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    accessToken: json["access_token"],
    refreshToken: json["refresh_token"],
    accessTokenValidTill: json["access_token_valid_till"],
    userId: json["user_id"],
    role: json["role"],
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "refresh_token": refreshToken,
    "access_token_valid_till": accessTokenValidTill,
    "user_id": userId,
    "role": role,
  };
}
