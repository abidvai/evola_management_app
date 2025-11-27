import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service_model.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/favorite/widgets/saved_service_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FavoriteScreen extends StatelessWidget {
  FavoriteScreen({super.key});

  final FavouriteController favouriteController = Get.put(
    FavouriteController(),
  );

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
    return SafeArea(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(
                top: true,
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.only(left: 14.h, top: 22.h),
                  child: Text(
                    'Favourite',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Obx(() {
                if (favouriteController.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                } else if (favouriteController.savedServiceList.isEmpty) {
                  return SizedBox(
                    height: 1.sh - 200.h,
                    child: Center(child: Text('No Saved Service yet')),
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

                      return ExpansionTile(
                        expandedCrossAxisAlignment: CrossAxisAlignment.start,
                        collapsedIconColor: AppColors.primary,
                        collapsedTextColor: AppColors.primary,
                        shape: RoundedRectangleBorder(),
                        collapsedShape: RoundedRectangleBorder(),
                        minTileHeight: 50.h,
                        title: Text(
                          '$listingTitle (${services.length})',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 8.h),
                              Container(
                                clipBehavior: Clip.none,
                                height: 190.h,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.only(left: 16.h),
                                  itemBuilder: (context, index) {
                                    return SavedServiceCard(
                                      model: services[index],
                                    );
                                  },
                                  itemCount: services.length,
                                ),
                              ),
                              SizedBox(height: 10.h),
                            ],
                          ),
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
      ),
    );
  }
}
