import 'dart:io';
import 'dart:typed_data';

import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/view/provider/api_services/service_customization.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:video_player/video_player.dart';

import '../../../../model/order_model/order_history_model.dart';
import '../../../../routes.dart';
import '../../../../utils.dart' as utils;
import '../../../../widgets/google_map.dart';

class ServiceCreationController extends GetxController {
  ServiceCustomization serviceCustomization = ServiceCustomization();

  // ServiceCreateRequest();
  // final ProviderSignupController providerSignupController = Get.find<ProviderSignupController>();

  RxBool isLoading = RxBool(false);

  /// create service
  ///
  RxInt selectedCategoryId = RxInt(-1);
  RxString selectedCategoryName = RxString('');
  RxString fromTime = RxString('');
  RxString toTime = RxString('');
  GoogleMapLocation? selectedLocation;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceTagController = TextEditingController();

  /// upload photos
  RxList<File?> profolioPhoto = List<File?>.filled(
    7,
    null,
    growable: false,
  ).obs;
  RxList<Uint8List?> imageDataList = List<Uint8List?>.filled(
    7,
    null,
    growable: false,
  ).obs;

  Rx<VideoPlayerController?> videoController = Rx<VideoPlayerController?>(null);

  /// Optional: Clear all images
  ///
  void clearImage(int index) {
    profolioPhoto[index] = null;
    imageDataList[index] = null;
  }

  /// Clear video
  void clearVideo() {
    videoController.value?.dispose();
    videoController.value = null;
  }

  /// Cover Photo
  Rx<File?> coverPhoto = Rx<File?>(null);
  Rx<Uint8List?> coverPhotoData = Rx<Uint8List?>(null);

  /// Clear Cover Photo
  void clearCoverPhoto() {
    coverPhoto.value = null;
    coverPhotoData.value = null;
  }

  /// add additional
  ///
  TextEditingController additionalTitleController = TextEditingController();
  TextEditingController additionalDescriptionController =
      TextEditingController();
  TextEditingController priceController = TextEditingController();
  RxList<CreateAdditional> additionalServices = <CreateAdditional>[].obs;

  /// Image
  Rx<File?> selectedPhoto = Rx<File?>(null);
  Rx<Uint8List?> selectedImageData = Rx<Uint8List?>(null);

  /// Clear Image
  void clearSelectedImage() {
    selectedPhoto.value = null;
    selectedImageData.value = null;
  }

  /// Special Benefit
  ///
  RxList<Benefit> benefitList = <Benefit>[].obs;
  TextEditingController benefitTitle = TextEditingController();
  TextEditingController benefitDescription = TextEditingController();

  Future<void> createService() async {
    try {
      isLoading.value = true;
      final token = await AppHelper.instance.getAccessToken();

      if (token == null) return;

      final request = ServiceCreateRequest(
        category: selectedCategoryId.value,
        title: titleController.text,
        description: titleController.text,
        location: selectedLocation?.name ?? '',
        placeId: selectedLocation?.placeId ?? '0.0',
        //TODO : Lat and long need form map
        latitude: '23.69',
        longitude: '32.56',
        timeFrom: fromTime.value,
        timeTo: toTime.value,
        price: priceTagController.text,
        additionals: additionalServices,
        benefits: benefitList,
        coverPhoto: coverPhoto.value!,
        portfolioPhotos: profolioPhoto.whereType<File>().toList(),
      );
      final result = await serviceCustomization.createService(
        bearerToken: token,
        data: request,
      );

      if (result.data == true) {
        utils.showCustomToast(
          text: 'service created successfully',
          toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
        );
        myRoutes.go(CustomRouts.providerHome);
      } else {
        Future.delayed(Duration(seconds: 3), () {
          utils.showCustomToast(
            text: 'service creation failed. please try again...',
          );
          myRoutes.go(CustomRouts.providerHome);
        });
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    additionalTitleController.dispose();
    additionalDescriptionController.dispose();
    priceController.dispose();
    titleController.dispose();
    descriptionController.dispose();
    priceTagController.dispose();
    benefitTitle.dispose();
    benefitDescription.dispose();
    videoController.close();
    super.dispose();
  }
}
