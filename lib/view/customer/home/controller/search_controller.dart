import 'package:evola/model/home/services_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../services/searching_api.dart';


class SearchControllerEx extends GetxController {
  final SearchService searchService = SearchService();
  RxList<ServicesModel> searchServicesList = <ServicesModel>[].obs;
  RxString searchText = RxString('');
  TextEditingController searchController = TextEditingController();
  RxBool isLoading = RxBool(false);

  Future<void> searchFunc() async {
    try {
      isLoading.value = true;
      final result = await searchService.searchFeature(searchText.value);

      if (result.data!.isNotEmpty) {
        searchServicesList.assignAll(result.data!);
      } else {
        isLoading.value = false;
        print(result.error);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
