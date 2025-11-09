import 'package:evola/view/provider/services/auth/signup_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../model/services/category_list_model.dart';
import '../../../../utils.dart' as utils;
import '../../provider/model/request_signup_model.dart';

class ProviderSignupController extends GetxController {
  SellerProfileCompleteRequest requestModel = SellerProfileCompleteRequest();
  SignupService service = SignupService();

  RxBool isLoading = RxBool(false);
  RxList<CategoryListModel> categoryList = <CategoryListModel>[].obs;

  Future<void> getCategoryList() async {
    try {
      isLoading.value = true;

      final result = await service.getCategory();

      if (result.data != null) {
        categoryList.assignAll(result.data!);
      } else {
        utils.showCustomToast(text: result.error ?? 'Error fetching category');
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getCategoryList();
  }
}