import 'dart:io';

import 'package:evola/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constants/helper/App_helper.dart';
import '../../../../model/services/category_list_model.dart';
import '../../../../utils.dart' as utils;
import '../../../provider/api_services/auth/signup_service.dart';
import '../../provider/model/request_signup_model.dart';

class ProviderSignupController extends GetxController {
  SellerProfileCompleteRequest requestModel = SellerProfileCompleteRequest();
  SignupService service = SignupService();

  RxBool isLoading = RxBool(false);
  RxBool isCategory = RxBool(false);
  RxList<CategoryListModel> categoryList = <CategoryListModel>[].obs;

  Future<void> getCategoryList() async {
    try {
      isCategory.value = true;

      final result = await service.getCategory();

      if (result.data != null) {
        categoryList.assignAll(result.data!);
      } else {
        utils.showCustomToast(text: result.error ?? 'Error fetching category');
      }
    } catch (e) {
      print(e);
    } finally {
      isCategory.value = false;
    }
  }

  Future<void> signupCompleted() async {
    try {
      isLoading.value = true;

      final token = await AppHelper.instance.getAccessToken();
      if (token == null) return;

      // Map? information;
      //
      // if (requestModel.information?.name?.)

      final result = await service.completeSellerProfile(
        bearerToken: token,
        userType: requestModel.userType ?? '',
        teamSize: requestModel.teamSize ?? '',
        photoFile: requestModel.photo,
        coverPhotoFile: requestModel.coverPhoto,
        information: {
          'name': requestModel.information?.name ?? '',
          'description': requestModel.information?.description ?? '',
        },
        workDetails: {
          'work_details': requestModel.workDetails?.category ?? '',
          'experience': requestModel.workDetails?.experience ?? '',
        },
        attachments: requestModel.attachments ?? [],
      );

      if (result.data != null) {
        myRoutes.go(CustomRouts.congratulations);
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
