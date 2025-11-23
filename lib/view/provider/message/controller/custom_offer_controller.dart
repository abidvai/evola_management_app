import 'dart:convert';

import 'package:evola/main.dart';
import 'package:evola/view/provider/message/model/offer_request_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../utils.dart' as utils;
import '../../../../widgets/google_map.dart';
import '../../home/model/provider_service_model.dart';

class CustomOfferController extends GetxController {
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  RxInt selectedDate = RxInt(0);
  RxString selectedTime = RxString('');
  Rxn<GoogleMapLocation> selectedLocation = Rxn<GoogleMapLocation>(null);
  Rxn<ProviderServiceModel> selectedService = Rxn<ProviderServiceModel>(null);

  void clearAll() {
    descriptionController.clear();
    priceController.clear();
    selectedDate.value = 0;
    selectedLocation.value = null;
    selectedTime.value = '';
    selectedService.value = null;
  }

  Future<bool> sentOffer(OfferRequest data) async {
    if (channel == null) {
      print('Socket disconnected');
      utils.showCustomToast(text: 'Connection lost. Reconnecting...');
      return false;
    }
    try {
      final jsonData = jsonEncode(data.toJson());

      debugPrint('Sending offer: $jsonData');

      channel!.sink.add(jsonData);
      clearAll();

      return true;
    } catch (e) {
      //  5. Error handling
      debugPrint('Offer send error: $e');
      utils.showCustomToast(text: 'Failed to send offer');
      return false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    descriptionController.dispose();
    priceController.dispose();
  }
}
