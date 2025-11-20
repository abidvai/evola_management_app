import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service_model.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/home/controller/homeTabController.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../service/service_details_ex.dart';

class SavedServiceCard extends StatelessWidget {
  final SavedServiceModel model;

  SavedServiceCard({super.key, required this.model});

  final HomeTabController homeController = Get.find<HomeTabController>();
  final FavouriteController favouriteController =
      Get.find<FavouriteController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final index = homeController.serviceList.indexWhere(
          (e) => e.id == model.service?.id,
        );
        if (index != -1) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return ServiceDetailsEx(
                  model: homeController.serviceList[index],
                );
              },
            ),
          );
        }
      },
      child: Container(
        width: 164.w,
        margin: EdgeInsets.only(right: 10.w),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Hero(
                  tag: model.id ?? 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: CachedNetworkImage(
                      width: 164.w,
                      height: 136.h,
                      fit: BoxFit.cover,
                      imageUrl:
                          model.service?.coverPhoto ??
                          'https://images.pexels.com/photos/1164985/pexels-photo-1164985.jpeg',
                      placeholder: (context, url) => Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.withValues(alpha: 0.3),
                        ),
                      ),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                  ),
                ),
                Obx(() {
                  final service = homeController.serviceList.firstWhereOrNull(
                    (e) => e.id == model.service?.id,
                  );
                  print(service?.id.toString());

                  final isFav = service?.savedAsFavourite ?? false;

                  return Container(
                    margin: EdgeInsets.all(5.h),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        favouriteController.removeSaved(model.id!);
                      },
                      icon: Icon(Icons.favorite, color: Colors.red, size: 20.w),
                    ),
                  );
                }),
              ],
            ),
            SizedBox(height: 8.h),
            Container(
              height: 20.h,
              width: double.infinity,
              child: Text(
                model.service?.title ?? 'unknown',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
            SizedBox(height: 2.h),
            Row(
              children: [
                Text(
                  '\$${model.service?.price.toString()}',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 15.sp,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(bottom: 2.h, right: 4.w),
                  child: Icon(
                    Icons.star_rate_rounded,
                    size: 20,
                    color: Colors.yellow[600],
                  ),
                ),
                Text(
                  '${model.averageRating.toString()}',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 15.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
