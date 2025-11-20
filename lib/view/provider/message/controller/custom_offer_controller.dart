

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../widgets/google_map.dart';
import '../../home/controller/my_service_controller.dart';

class CustomOfferController extends GetxController {
  MyServiceController myServiceController = Get.find<MyServiceController>();

  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  int? _selectedDate;
  RxString selectedTime = RxString('');
  GoogleMapLocation? selectedLocation;

  // final serviceList =
}