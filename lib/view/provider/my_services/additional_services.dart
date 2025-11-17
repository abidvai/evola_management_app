import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/my_services/add_additional_services.dart';
import 'package:evola/view/provider/my_services/controller/service_creation_controller.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart';

import '../../../utils.dart' as utils;
import 'controller/service_creation_controller.dart';
import 'model/sevice_create_request_model.dart';

class AdditionalServices extends StatelessWidget {
  final ServiceCreationController controller =
      Get.find<ServiceCreationController>();

  AdditionalServices({super.key});

  final _header = SafeArea(
    bottom: false,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            myRoutes.pop();
          },
          child: Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.border,
            ),
            child: Center(
              child: Icon(
                Icons.arrow_back_ios_rounded,
                size: 16.w,
                color: AppColors.text,
              ),
            ),
          ),
        ),
        Text(
          'Additional Services',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        GestureDetector(
          onTap: () {
            myRoutes.push(CustomRouts.spacialBenefits);
          },
          child: Text(
            'Skip',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _serviceItem(CreateAdditional additional) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10.h),
      margin: EdgeInsets.only(bottom: 24.h),
      decoration: BoxDecoration(
        border: Border.all(width: 1.5.h, color: AppColors.primary),
        borderRadius: BorderRadius.circular(12.r)
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: additional.image != null
                ? Image.file(
                    additional.image!,
                    width: 84.w,
                    height: 72.w,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.broken_image_outlined);
                    },
                  )
                : Container(
                    width: 84.w,
                    height: 72.w,
                    color: Colors.grey.shade200,
                    child: Icon(
                      Icons.image_outlined,
                      color: Colors.grey,
                      size: 28.w,
                    ),
                  ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  additional.title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2.h),
                Text(
                  additional.description,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  additional.price.toString(),
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6.w),
          GestureDetector(
            onTap: () {
              controller.additionalServices.remove(additional);
            },
            child: SvgPicture.asset('assets/icons/trash.svg', width: 22.w),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Obx(() {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        _header,
                        SizedBox(height: 36.h),
                        ...controller.additionalServices.map((additional) {
                          return _serviceItem(additional);
                        }).toList(),
                      ],
                    ),
                  );
                }),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 12.w,
                          color: Colors.red[300],
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          'You can add up-to 5 additional api_services',
                          style: TextStyle(
                            color: Colors.red[300],
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    PrimaryButton(
                      text: 'Add',
                      onTap: () async {
                        if(controller.additionalServices.length < 5){
                          myRoutes.push(CustomRouts.addAdditionalServices);
                        } else {
                          utils.showCustomToast(text: 'You can add only up to 5 additional services');
                        }
                      },
                      leading: Icon(
                        Icons.add,
                        size: 20.w,
                        color: AppColors.primary,
                      ),
                      backgroundColor: Color(0xffF9F4FF),
                      textStyle: TextStyle(
                        color: AppColors.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    PrimaryButton(
                      text: 'Next',
                      onTap: () {
                        myRoutes.push(CustomRouts.spacialBenefits);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
