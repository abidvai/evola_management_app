import 'dart:io';
import 'dart:typed_data';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/view/provider/api_services/service_customization.dart';
import 'package:evola/view/provider/home/controller/provider_home_controller.dart';
import 'package:evola/view/provider/home/controller/my_service_controller.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../../../routes.dart';
import '../../../../utils.dart' as utils;
import '../../../../widgets/google_map.dart';
import '../../../auth/controller/provider/provider_signup_controller.dart';

class ServiceCreationController extends GetxController {
  ServiceCustomization serviceCustomization = ServiceCustomization();
  MyServiceController serviceController = Get.put(MyServiceController());
  HomeController homeController = Get.find<HomeController>();
  ProviderSignupController providerSignupController =
      Get.find<ProviderSignupController>();

  void initializeDefaultCategory() {
    if (providerSignupController.categoryList.isNotEmpty) {
      final firstCategory = providerSignupController.categoryList.first;
      selectedCategoryName.value = firstCategory.title ?? '';
      selectedCategoryId.value = firstCategory.id ?? -1;
    }
  }

  RxBool isLoading = RxBool(false);
  RxString type = RxString('');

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
        type: type.value,
        category: selectedCategoryId.value,
        title: titleController.text,
        description: titleController.text,
        location: selectedLocation?.name ?? '',
        placeId: selectedLocation?.placeId ?? '0.0',
        latitude: selectedLocation?.position.latitude.toString() ?? '0.0',
        longitude: selectedLocation?.position.longitude.toString() ?? '0.0',
        timeFrom: fromTime.value,
        timeTo: toTime.value,
        price: priceTagController.text,
        additionals: additionalServices,
        benefits: benefitList,
        coverPhoto: coverPhoto.value!,
        portfolioPhotos: profolioPhoto.whereType<File>().toList(),
      );

      print(type.value);
      final result = await serviceCustomization.createService(
        bearerToken: token,
        data: request,
      );

      if (result.data == true) {
        serviceController.fetchProviderService();
        homeController.fetchAnalytics();
        clearAllFields();
        utils.showCustomToast(
          text: 'service created successfully',
          toastType: utils.ToastTypesInfo(utils.ToastTypes.success),
        );
        myRoutes.go(CustomRouts.providerHome);
      } else {
        clearAllFields();
        utils.showCustomToast(text: 'service creation failed');
        myRoutes.go(CustomRouts.providerHome);
      }
    } catch (e) {
      clearAllFields();
      utils.showCustomToast(text: 'service creation failed');
      myRoutes.go(CustomRouts.providerHome);
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void clearAllFields() {
    // Reset text fields
    titleController.clear();
    descriptionController.clear();
    priceTagController.clear();

    // Reset selected category
    selectedCategoryId.value = -1;
    selectedCategoryName.value = '';

    // Reset time
    fromTime.value = '';
    toTime.value = '';

    // Reset location
    selectedLocation = null;

    // Reset cover photo
    clearCoverPhoto();

    // Reset portfolio photos
    for (int i = 0; i < profolioPhoto.length; i++) {
      clearImage(i);
    }

    // Reset video
    clearVideo();

    // Reset additional services
    additionalServices.clear();
    additionalTitleController.clear();
    additionalDescriptionController.clear();
    priceController.clear();

    // Reset benefits
    benefitList.clear();
    benefitTitle.clear();
    benefitDescription.clear();

    // Reset selected image
    clearSelectedImage();
    selectedLocation = null;

    print('✅ All fields cleared successfully');
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initializeDefaultCategory();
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
