import 'package:evola/common_widget/Service_showing_card.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/model/service_model.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/favorite/widgets/favorite_item.dart';
import 'package:evola/view/customer/favorite/widgets/saved_service_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class FavoriteScreen extends StatelessWidget {
  FavoriteScreen({super.key});

  final FavouriteController favouriteController = Get.put(
    FavouriteController(),
  );

  // Function to group services by listing title
  Map<String, List<SavedServiceModel>> groupServicesByListing(
    List<SavedServiceModel> services,
  ) {
    final Map<String, List<SavedServiceModel>> grouped = {};

    for (var service in services) {
      final title = service.listing?.title ?? 'Unlisted';
      if (grouped.containsKey(title)) {
        grouped[title]!.add(service);
      } else {
        grouped[title] = [service];
      }
    }

    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              top: true,
              bottom: false,
              child: Text(
                'Saved',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Obx(() {
              if (favouriteController.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              } else if (favouriteController.savedServiceList.isEmpty) {
                return Expanded(
                  child: SizedBox(
                    height: 1.sh - 200.h,
                    child: Center(child: Text('No Saved Service yet')),
                  ),
                );
              } else {
                final groupedServices = groupServicesByListing(
                  favouriteController.savedServiceList,
                );
        
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: groupedServices.entries.map((entry) {
                    final listingTitle = entry.key;
                    final services = entry.value;
        
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Listing title
                        Text(
                          listingTitle,
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8.h),
        
                        // Services under this listing
                        Column(
                          children: services.map((service) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: SavedServiceCard(model: service),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    );
                  }).toList(),
                );
              }
            }),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
