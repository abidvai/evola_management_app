import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/home/controller/homeTabController.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../view/service/service_details_ex.dart';

class ServiceShowingCard extends StatelessWidget {
  final ServicesModel model;

  ServiceShowingCard({super.key, required this.model});

  final HomeTabController homeController = Get.find<HomeTabController>();
  final FavouriteController favouriteController =
      Get.find<FavouriteController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return ServiceDetailsEx(model: model);
            },
          ),
        );
      },
      child: Container(
        width: 164.w,
        margin: EdgeInsets.only(right: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                        height: 126.h,
                      fit: BoxFit.cover,
                      imageUrl: model.coverPhoto ?? '',
                      placeholder: (context, url) => Container(decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.3)),),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                  ),
                ),
                Obx(() {
                  final service = homeController.serviceList.firstWhereOrNull(
                    (e) => e.id == model.id,
                  );

                  final isFav = service?.savedAsFavourite ?? false;

                  return Container(
                    margin: EdgeInsets.all(8.h),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.3),
                        shape: BoxShape.circle
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        if (!isFav) {
                          showDialog(
                            context: context,
                            builder: (context) => showFavModal(context),
                          );
                        }
                      },
                      icon: isFav
                          ? Icon(Icons.favorite, color: Colors.red)
                          : Icon(
                              Icons.favorite_border_outlined,
                              color: Colors.white,
                              size: 22.h,
                            ),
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
                model.title ?? 'unknown',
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
                  '\$${model.price.toString()}',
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

  Widget showFavModal(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Choose a list title',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),

      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// SCROLLABLE AREA
            SizedBox(
              height: 300.h,
              child: Obx(() {
                final favList = favouriteController.userCreatedFavList;

                final uniqueTitles = favouriteController.savedServiceList
                    .map((e) => e.listing?.title ?? 'unspecified title')
                    .toSet()
                    .toList();

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (favList.isEmpty &&
                          favouriteController.savedServiceList.isEmpty)
                        Center(
                          child: Text(
                            'No favourite lists yet',
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      else
                        ListView.builder(
                          reverse: true,
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: favList.length,
                          itemBuilder: (context, index) {
                            final favTitle = favList[index];
                            return Column(
                              children: [
                                ListTile(
                                  title: Text(
                                    favTitle,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  onTap: () {
                                    favouriteController.addFavService(
                                      model.id ?? -1,
                                      favTitle,
                                    );
                                    favouriteController.toggleFav(model.id!);
                                    Navigator.pop(context);
                                  },
                                ),
                                Divider(thickness: 1.h),
                              ],
                            );
                          },
                        ),

                      /// Second list
                      if (favouriteController.savedServiceList.isNotEmpty)
                        ListView.separated(
                          padding: EdgeInsets.only(left: 12.w, bottom: 20.h),
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount:
                          uniqueTitles.length,
                          separatorBuilder: (_, __) => SizedBox(
                            height: 20.h,
                            child: Divider(thickness: 1.h),
                          ),
                          itemBuilder: (context, index) {
                            final title = uniqueTitles[index];
                            return GestureDetector(
                              onTap: () {
                                favouriteController.addFavService(
                                  model.id ?? -1,
                                  title,
                                );
                                favouriteController.toggleFav(model.id!);
                                Navigator.pop(context);
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.h),
                                child: Text(
                                  title?? 'unspecified title',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                );
              }),
            ),

            SizedBox(height: 16.h),

            /// FIXED BUTTON (NOT SCROLLABLE)
            PrimaryButton(
              text: 'Create new list',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    /// Add a title
                    ///
                    return AlertDialog(
                      contentPadding: EdgeInsets.all(20.h),
                      title: Text(
                        'Create new list',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InputFieldVOne(
                            hintText: 'List title..',
                            controller: favouriteController.saveFavTitle,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(
                                color: Colors.black54,
                                width: 1,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                      backgroundColor: AppColors.surface.withValues(alpha: 0.2)
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Cancel', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent.shade100),),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: FilledButton(
                                  onPressed: () {
                                    final title = favouriteController
                                        .saveFavTitle
                                        .text
                                        .trim();
                                    if (title.isNotEmpty) {
                                      favouriteController.userCreatedFavList
                                          .add(title);
                                      favouriteController.addFavItemLocally(
                                        title,
                                      );
                                    }
                                    favouriteController.saveFavTitle.clear();
                                    Navigator.pop(context);
                                  },
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12.r),

                                    ),

                                  ),
                                  child: Text(
                                    'Save',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.surface,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


