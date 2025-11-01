import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:evola/testing/service_details_ex.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/home/controller/home_controller.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PopularDestinationCardTest extends StatelessWidget {
  final ServicesModel model;

  PopularDestinationCardTest({super.key, required this.model});

  final HomeController homeController = Get.find<HomeController>();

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
        margin: EdgeInsets.only(right: 16.w),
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
                      width: 164.w,
                      height: 136.w,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 164.w,
                          height: 136.w,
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
                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) =>
                          _customModal(context, homeController),
                    );
                  },
                  icon: Icon(
                    Icons.favorite_border_outlined,
                    color: Colors.white,
                    size: 22.h,
                  ),
                ),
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

  Widget _customModal(BuildContext context, HomeController homeController) {
    return Center(
      child: Container(
        width: 1.sw - 40.w,
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          color: AppColors.surface,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.close),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Save to list',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
                textAlign: TextAlign.start,
              ),
            ),
            ...List.generate(homeController.favTitle.length, (index) {
              return CheckboxListTile(
                value: homeController.isFavTitleSelected[index],
                onChanged: (value) {
                  homeController.isFavTitleSelected[index] = value ?? false;
                },
                title: Text(homeController.favTitle[index]),
              );
            }),
            SizedBox(height: 26.h),
            Column(
              children: [
                PrimaryButton(
                  text: 'Create new list',
                  onTap: () {
                    print('####################### clicked');
                    homeController.isVisibleInputField.value = true;
                    homeController.favTitle.add(
                      homeController.listTitleController.text,
                    );
                  },
                ),
              ],
            ),
            if (homeController.isVisibleInputField.value)
              createFavList(homeController),
          ],
        ),
      ),
    );
  }

  Widget createFavList(HomeController homeController) {
    return Column(
      children: [
        InputFieldVOne(
          hintText: 'list title',
          controller: homeController.listTitleController,
        ),
        ElevatedButton(
          onPressed: () {
            String newList = homeController.listTitleController.text.trim();

            if (newList.isNotEmpty) {
              homeController.favTitle.add(newList);
              homeController.listTitleController.clear();
              homeController.isVisibleInputField.value = false;
            }
          },
          child: Text('Save'),
        ),
      ],
    );
  }
}
