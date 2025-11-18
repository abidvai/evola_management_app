import 'dart:convert';

import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/model/chat/conversion_list_model.dart';
import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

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

}
