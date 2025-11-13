import 'package:evola/model/service_model.dart';
import 'package:evola/view/customer/home/controller/homeTabController.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../services/favourite_api.dart';
import '../../../../utils.dart' as utils;

class FavouriteController extends GetxController {
  FavouriteApi favouriteApi = FavouriteApi();
  final TextEditingController saveFavTitle = TextEditingController();
  final HomeTabController homeTabController = Get.put(HomeTabController());

  final FavouriteApi favService = FavouriteApi();
  RxList<SavedServiceModel> savedServiceList = <SavedServiceModel>[].obs;
  RxBool isLoading = RxBool(false);
  RxString favListTitle = RxString('');
  RxList<String> userCreatedFavList = <String>[].obs;
  RxBool isSelected = RxBool(false);


  Future<void> toggleFav(int serviceId) async {
    final index = homeTabController.serviceList.indexWhere(
      (e) => e.id == serviceId,
    );

    if (index != -1) {
      final current = homeTabController.serviceList[index];
      final newValue = !(current.savedAsFavourite);
      final updated = current.copyWith(savedAsFavourite: newValue);

      homeTabController.serviceList[index] = updated;

      homeTabController.serviceList.refresh();
    }
  }

  Future<void> fetchFavService() async {
    try {
      isLoading.value = true;

      final result = await favService.getSavedService();

      if (result.isNotEmpty) {
        savedServiceList.assignAll(result);
        refresh();
      } else {
        print(result.length);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeSaved(int serviceId) async {
    try {
      isLoading.value = true;

      savedServiceList.removeWhere((e) => e.id == serviceId);
      savedServiceList.refresh();

      final index = homeTabController.serviceList.indexWhere(
            (e) => e.id == serviceId,
      );
      if (index != -1) {
        final current = homeTabController.serviceList[index];
        final updated = current.copyWith(savedAsFavourite: false);
        homeTabController.serviceList[index] = updated;
        homeTabController.serviceList.refresh();
      }

      final result = await favouriteApi.removeSavedService(serviceId);

      if (result.success) {
        homeTabController.fetchServices();
        await fetchFavService();
      } else {
        utils.showCustomToast(text: result.error ?? 'Failed to remove');
        await fetchFavService();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> addFavService(int id, String title) async {
    try {
      isLoading.value = true;

      final index = savedServiceList.indexWhere((e) => e.id == id);

      if (index != -1) {
        final currentService = homeTabController.serviceList[index];

        final updatedService = currentService.copyWith(
          savedAsFavourite: !currentService.savedAsFavourite,
        );

        homeTabController.serviceList[index] = updatedService;
      } else {
        print("Service with id $id not found");
      }

      final result = await favouriteApi.saveService(id, title);

      if (result.data!) {
        fetchFavService();
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void addFavItemLocally(String title) async {
    final pref = await SharedPreferences.getInstance();
    List<String> currentList = pref.getStringList('userFavList') ?? [];

    if (!currentList.contains(title)) {
      currentList.add(title);
      await pref.setStringList('userFavList', currentList);
    }

    userCreatedFavList.assignAll(currentList);
  }

  void loadSavedData() async {
    final pref = await SharedPreferences.getInstance();
    final savedList = pref.getStringList('userFavList') ?? [];
    userCreatedFavList.assignAll(savedList);
  }

  @override
  void onInit() {
    super.onInit();
    fetchFavService();
    loadSavedData();
  }
}
