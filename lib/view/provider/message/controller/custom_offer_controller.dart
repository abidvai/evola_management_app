import 'dart:convert';

import 'package:evola/main.dart';
import 'package:evola/view/provider/message/model/offer_request_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import '../../../../widgets/google_map.dart';
import '../../home/controller/my_service_controller.dart';
import '../../home/model/provider_service_model.dart';

class CustomOfferController extends GetxController {
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  RxInt selectedDate = RxInt(0);
  RxString selectedTime = RxString('');
  Rxn<GoogleMapLocation> selectedLocation = Rxn<GoogleMapLocation>(null);
  Rxn<ProviderServiceModel> selectedService = Rxn<ProviderServiceModel>(null);

  // GoogleMapLocation? selectedLocation;

  // final serviceList =

  void clearAll() {
    descriptionController.clear();
    priceController.clear();
    selectedDate.value = 0;
    selectedLocation.value = null;
    selectedTime.value = '';
    selectedService.value = null;
  }

  void sentOffer(OfferRequest data) {
    channel?.sink.add(jsonEncode(data.toJson()));
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
    descriptionController.dispose();
    priceController.dispose();
  }
}
