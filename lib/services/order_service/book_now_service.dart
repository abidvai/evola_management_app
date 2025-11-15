import 'dart:convert';

import 'package:evola/services/api_response.dart';
import 'package:evola/utils.dart';

import '../../view/service/model/book_now_model.dart';

class BookNowService {
  Future<ApiResponse<BookNowModel>> bookNowService(
    int serviceId,
    List<int> additionalIds,
    String eventTime,
    String eventDate,
    String eventLocation,
  ) async {
    try {
      final response = await CustomHttp.post(
        endpoint: '/user/book-service',
        body: {
          "service_id": serviceId,
          "additional_service_ids": additionalIds,
          "event_time": eventTime,
          "event_date": eventDate,
          "event_location": eventLocation,
        },
        needAuth: true,
        showFloatingError: false,
      );
      print('Status Code: ${response.statusCode}');
      print('Response Data: ${response.data}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        final json = response.data;
        final data = BookNowModel.fromJson(json);

        print('Parsing done');
        return ApiResponse.success(data);
      } else {
        final json = jsonDecode(response.error!);
        final error = json['message'];

        return ApiResponse.error(error);
      }
    } catch (e) {
      print('Parsing fail');
      return ApiResponse.error('Something went wrong jvai man');
    }
  }
}
