import 'package:evola/model/service_model.dart';
import 'package:evola/utils.dart';


class SavedService {
  Future<List<ModelService>> getSavedService() async {
    final response = await CustomHttp.get(
      endpoint: '/api/user/saved-list',
      needAuth: true,
      showFloatingError: false,
    );

    if(response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 204) {
      final List<dynamic> json = response.data;

      final List<ModelService> data = json.map((e) => ModelService.fromJson(e)).toList();
      print(data);
      return data;
    }else {
      return [];
    }
  }
}
