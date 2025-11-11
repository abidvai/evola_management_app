import 'dart:convert';
import 'dart:io';

import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import '../../../services/api_response.dart';
import '../../../utils.dart';

class ServiceCustomization {
  Future<ApiResponse<bool>> deleteService(int serviceId) async {
    try {
      final response = await CustomHttp.delete(
        endpoint: '/service/delete/$serviceId',
        needAuth: true,
        showFloatingError: false,
      );

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
        return ApiResponse.success(true);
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

  Future<ApiResponse<bool>> createService({
    required String bearerToken,
    required ServiceCreateRequest data,
  }) async {
    try {
      var uri = Uri.parse('http://10.10.12.10:3000/api/service/create');
      var request = http.MultipartRequest('POST', uri);

      request.headers['Authorization'] = 'Bearer $bearerToken';

      request.fields['category'] = data.category.toString();
      request.fields['title'] = data.title;
      request.fields['description'] = data.description;
      request.fields['location'] = data.location;
      request.fields['place_id'] = data.placeId;
      request.fields['latitude'] = data.latitude;
      request.fields['longitude'] = data.longitude;
      request.fields['price'] = data.price;
      request.fields['time_from'] = data.timeFrom;
      request.fields['time_to'] = data.timeTo;

      // Additionals
      for (int i = 0; i < (data.additionals?.length ?? 0); i++) {
        final additional = data.additionals![i];
        request.fields['additionals[$i][title]'] = additional.title;
        request.fields['additionals[$i][description]'] = additional.description;
        request.fields['additionals[$i][price]'] = additional.price.toString();

        if (additional.image != null) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'additionals[$i][image]',
              additional.image!.path,
              filename: basename(additional.image!.path),
            ),
          );
        }
      }

      // Benefits
      for (int i = 0; i < (data.benefits?.length ?? 0); i++) {
        final benefit = data.benefits![i];
        request.fields['benefits[$i][title]'] = benefit.title;
        request.fields['benefits[$i][description]'] = benefit.description;
      }

        // Cover photo
        request.files.add(
          await http.MultipartFile.fromPath(
            'cover_photo',
            data.coverPhoto.path,
            filename: basename(data.coverPhoto.path),
          ),
        );

        request.files.add(
          await http.MultipartFile.fromPath(
            'cover_photo',
            data.coverPhoto.path,
            filename: basename(data.coverPhoto.path),
          ),
        );

        for (var portfolio in data.portfolioPhotos) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'portfolio_photos',
              portfolio.path,
              filename: basename(portfolio.path),
            ),
          );
        }

        var streamedResponse = await request.send();
        var response = await http.Response.fromStream(streamedResponse);

        if (response.statusCode == 200 || response.statusCode == 201) {
          print('Success: ${response.body}');
          return ApiResponse.success(true);
        } else {
          print('Error: ${response.statusCode}');
          print('Response: ${response.body}');
          throw Exception('Failed to complete profile: ${response.statusCode}');
        }
      } catch (e) {
      print('Exception: $e');
      rethrow;
    }
  }
}
