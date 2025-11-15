import 'dart:convert';

import 'package:evola/model/home/services_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../services/searching_api.dart';


class SearchControllerEx extends GetxController {
  final SearchService searchService = SearchService();
  RxList<ServicesModel> searchServicesList = <ServicesModel>[].obs;
  RxString searchText = RxString('');
  TextEditingController searchController = TextEditingController();
  RxBool isLoading = RxBool(false);

  RxList<String> recentSearch= <String>[].obs;

  Future<void> saveRecentSearches(List<String> list) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String jsonList = jsonEncode(list);
    await prefs.setString('recent_search', jsonList);
  }

  Future<List<String>> loadRecentSearches() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? jsonList = prefs.getString('recent_search');
    if (jsonList == null) return [];

    List<dynamic> decoded = jsonDecode(jsonList);
    return decoded.cast<String>();
  }

  void initRecentSearches() async {
    List<String> loaded = await loadRecentSearches();
    recentSearch.assignAll(loaded);
  }

  @override
  void onInit() {
    initRecentSearches();
    loadRecentSearches();
    super.onInit();
  }


  Future<void> searchFunc(String searchQuery) async {
    try {
      isLoading.value = true;
      final result = await searchService.searchFeature(searchQuery);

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
