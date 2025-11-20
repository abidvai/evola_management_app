import 'dart:convert';
import 'dart:io';

import 'package:evola/constants/credential.dart';
import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/model/chat/conversion_list_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

class ConversationService {
  Future<ApiResponse<List<ConversationListModel>>> getConversationList() async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/chat/conversations',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<ConversationListModel> conversation = json
            .map((e) => ConversationListModel.fromJson(e))
            .toList();

        return ApiResponse.success(conversation);
      } else {
        final json = jsonDecode(response.error!);
        final error = json['message'];

        return ApiResponse.error(error);
      }
    } catch (e) {
      print(e);
      return ApiResponse.error('Something went wrong');
    }
  }

  Future<ApiResponse<List<ChatsModel>>> getChats(int id) async {
    try {
      final response = await CustomHttp.get(
        endpoint: '/api/chat/conversation/$id/messages',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final List<dynamic> json = response.data;
        final List<ChatsModel> conversation = json
            .map((e) => ChatsModel.fromJson(e))
            .toList();

        return ApiResponse.success(conversation);
      } else {
        final json = jsonDecode(response.error!);
        final error = json['message'];

        return ApiResponse.error(error);
      }
    } catch (e) {
      print(e);
      return ApiResponse.error('Something went wrong');
    }
  }

  Future<bool> sentImage(String conversation,
      String receiver,
      String message_type,
      List<File> media,
      String token) async {
    try {
      final url = '${AppCredentials.domain}/api/chat/send-image';
      var request = http.MultipartRequest('POST', Uri.parse(url));

      request.fields['conversation'] = conversation;
      request.fields['receiver'] = receiver;
      request.fields['message_type'] = message_type;

      for (var file in media) {
        request.files.add(
            await http.MultipartFile.fromPath(
                'media', file.path, filename: basename(file.path))
        );
      }

      request.headers['Authorization'] = 'Bearer $token';

      var response = await request.send();

      final respStr = await response.stream.bytesToString();
      print('Server response: $respStr');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }
}
