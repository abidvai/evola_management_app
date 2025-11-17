import 'package:evola/view/service/model/view_seller_model.dart';
import 'package:get/get.dart';
import '../../../model/home/service_deails_model.dart';
import '../../../services/home/home_section_api.dart';
import '../../../services/view_seller.dart';
import '../../../utils.dart' as utils;

class ServiceDetailsController extends GetxController {
  final int serviceId;

  ServiceDetailsController({required this.serviceId});

  final sellerApi = ViewSeller();
  Rxn<ViewSellerDetailsModel> sellerDetails = Rxn(null);

  RxBool isLoading = RxBool(false);
  final homeApi = HomeSectionApi();
  Rxn<ServicesDetailsModel> serviceDetails = Rxn(null);

  RxList<int> selectedAdditionalIds = <int>[].obs;

  bool isSelected(int id) => selectedAdditionalIds.contains(id);

  void toggleSelection(int id) {
    if (isSelected(id)) {
      selectedAdditionalIds.remove(id);
    } else {
      selectedAdditionalIds.add(id);
    }
  }
  @override
  void onInit() {
    super.onInit();
    fetchServiceDetails(serviceId);
    fetchSellerDetail(serviceDetails.value?.seller?.id);
  }

  Future<void> fetchServiceDetails(serviceId) async {
    try {
      isLoading.value = true;

      final result = await homeApi.getServiceDetails(serviceId);

      if (result.data != null) {
        serviceDetails.value = result.data;
      } else {
        utils.showCustomToast(text: result.error!);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchSellerDetail(sellerId) async {
    try {
      isLoading.value = true;

      final result = await sellerApi.viewSeller(sellerId);

      if(result.data != null) {
        sellerDetails.value = result.data;
      } else {
        print(result.error);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
