import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:evola/common_widget/service_details_ex.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/home/controller/homeTabController.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../utils.dart' as utils;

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
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Hero(
                  tag: model.id ?? 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.network(
                      model.coverPhoto ??
                          'https://images.pexels.com/photos/1164985/pexels-photo-1164985.jpeg',
                      width: 364.w,
                      height: 130.h,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 164.w,
                          height: 140.h,
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.broken_image,
                            size: 40,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Obx(() {
                  final service = homeController.serviceList.firstWhereOrNull(
                        (e) => e.id == model.id,
                  );

                  final isFav = service?.savedAsFavourite ?? false;

                  return IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      if (!isFav) {
                        showDialog(
                          context: context,
                          builder: (context) => _showFavModal(context),
                        );
                      } else {
                        utils.showCustomToast(text: 'Already saved');
                      }
                    },
                    icon: isFav
                        ? Icon(Icons.favorite, color: Colors.red)
                        : Icon(
                            Icons.favorite_border_outlined,
                            color: Colors.white,
                            size: 22.h,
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

  Widget _showFavModal(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Choose a list title',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.text.withValues(alpha: 0.7),
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: Obx(() {
          final favList = favouriteController.userCreatedFavList;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (favList.isEmpty)
                  Center(
                    child: Text(
                      'No favourite lists yet',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                else
                  SizedBox(
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: favList.length,
                      itemBuilder: (context, index) {
                        final favTitle = favList[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              title: Text(
                                favTitle,
                                style: TextStyle(fontSize: 18.sp),
                              ),
                              contentPadding: EdgeInsets.zero,
                              onTap: () async {
                                favouriteController.addFavService(
                                  model.id ?? -1,
                                  favTitle,
                                );
                                favouriteController.toggleFav(model.id!);
                                Navigator.pop(context);
                              },
                            ),
                            SizedBox(height: 4.h),
                            Divider(thickness: 1.h),
                            SizedBox(height: 4.h),
                          ],
                        );
                      },
                    ),
                  ),
                SizedBox(height: 16.h),

                PrimaryButton(
                  text: 'Create new list',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        /// Add a title
                        ///
                        return AlertDialog(
                          title: Text('Create new list'),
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
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Cancel'),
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
                                        favouriteController.saveFavTitle
                                            .clear();
                                        Navigator.pop(context);
                                      },
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.indigo,
                                      ),
                                      child: Text('Save'),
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

                SizedBox(height: 8.h),
                Center(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel'),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
