import 'dart:convert';
import 'dart:io';

import 'package:evola/view/provider/my_services/edit_service.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import '../../../services/api_response.dart';
import '../../../utils.dart';
import '../my_services/model/edit_service_request.dart';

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
      var uri = Uri.parse('http://10.10.12.10:3000/api/service/create/v2');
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

      request.fields['additionals'] = jsonEncode(
        data.additionals
            ?.map(
              (e) => {
                'title': e.title,
                'description': e.description,
                'price': e.price.toString(),
              },
            )
            .toList(),
      );

      for (int i = 0; i < data.additionals!.length; i++) {
        final additional = data.additionals![i];
        if (additional.image != null) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'additionals_photos',
              additional.image!.path,
              filename: basename(additional.image!.path),
            ),
          );
        }
      }

      // // 1️⃣ Add JSON data as a string field
      //       request.fields['additionals'] = jsonEncode(
      //         data.additionals?.asMap().entries.map((entry) {
      //           final i = entry.key;
      //           final e = entry.value;
      //
      //           return {
      //             'title': e.title,
      //             'description': e.description,
      //             'price': e.price.toString(),
      //             'index': i, // ✅ include index for linking
      //           };
      //         }).toList(),
      //       );
      //
      // // 2️⃣ Attach each image with index-based key
      //       for (int i = 0; i < data.additionals!.length; i++) {
      //         final additional = data.additionals![i];
      //         if (additional.image != null) {
      //           request.files.add(
      //             await http.MultipartFile.fromPath(
      //               'additionals[$i]', // ✅ matches index in JSON
      //               additional.image!.path,
      //               filename: basename(additional.image!.path),
      //             ),
      //           );
      //         }
      //       }

      // Benefits
      request.fields['benefits'] = jsonEncode(
        data.benefits
            ?.map((e) => {'title': e.title, 'description': e.description})
            .toList(),
      );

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

  // /service/update/29

  /// Edit Service
  Future<ApiResponse<bool>> editService({
    required String bearerToken,
    required EditServiceRequest data,
    required int serviceId,
  }) async {
    try {
      var uri = Uri.parse(
        'http://10.10.12.10:3000/api/service/update/$serviceId',
      );
      var request = http.MultipartRequest('PUT', uri);

      request.headers['Authorization'] = 'Bearer $bearerToken';

      request.fields['category'] = data.category.toString();
      request.fields['title'] = data.title ?? '';
      request.fields['description'] = data.description ?? '';
      request.fields['location'] = data.location ?? '';
      request.fields['place_id'] = data.placeId ?? '';
      request.fields['latitude'] = data.latitude.toString();
      request.fields['longitude'] = data.longitude.toString();
      request.fields['price'] = data.price ?? '0.0';
      request.fields['time_from'] = data.timeFrom ?? '0.0';
      request.fields['time_to'] = data.timeTo ?? '0.0';

      // request.fields['additionals'] = jsonEncode(
      //   data.additionals
      //       ?.map(
      //         (e) => {
      //           'title': e.title,
      //           'description': e.description,
      //           'price': e.price.toString(),
      //         },
      //       )
      //       .toList(),
      // );

      // for (int i = 0; i < data.additionals!.length; i++) {
      //   final additional = data.additionals![i];
      //   if (additional.image != null) {
      //     request.files.add(
      //       await http.MultipartFile.fromPath(
      //         '${'additionals_photos[$i]'}',
      //         // 'additionals[$i]',// key that backend  will read
      //         additional.image!.path,
      //         filename: basename(additional.image!.path),
      //       ),
      //     );
      //   }
      // }

      // // 1️⃣ Add JSON data as a string field
      //       request.fields['additionals'] = jsonEncode(
      //         data.additionals?.asMap().entries.map((entry) {
      //           final i = entry.key;
      //           final e = entry.value;
      //
      //           return {
      //             'title': e.title,
      //             'description': e.description,
      //             'price': e.price.toString(),
      //             'index': i, // ✅ include index for linking
      //           };
      //         }).toList(),
      //       );
      //
      // // 2️⃣ Attach each image with index-based key
      //       for (int i = 0; i < data.additionals!.length; i++) {
      //         final additional = data.additionals![i];
      //         if (additional.image != null) {
      //           request.files.add(
      //             await http.MultipartFile.fromPath(
      //               'additionals[$i]', // ✅ matches index in JSON
      //               additional.image!.path,
      //               filename: basename(additional.image!.path),
      //             ),
      //           );
      //         }
      //       }

      // Benefits
      // request.fields['benefits'] = jsonEncode(
      //   data.benefits
      //       ?.map((e) => {'title': e.title, 'description': e.description})
      //       .toList(),
      // );

      // // Cover photo
      // request.files.add(
      //   await http.MultipartFile.fromPath(
      //     'cover_photo',
      //     data.coverPhoto!.path,
      //     filename: basename(data.coverPhoto!.path),
      //   ),
      // );

      //
      // for (var portfolio in data.portfolioPhotos) {
      //   request.files.add(
      //     await http.MultipartFile.fromPath(
      //       'portfolio_photos',
      //       portfolio.path,
      //       filename: basename(portfolio.path),
      //     ),
      //   );
      // }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 204) {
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
