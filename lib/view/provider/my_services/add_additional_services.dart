import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:dotted_border/dotted_border.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/order_model/order_history_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:evola/utils.dart' as utils;

import 'controller/service_creation_controller.dart';

class AddAdditionalServices extends StatelessWidget {
  final ServiceCreationController controller =
      Get.find<ServiceCreationController>();

  AddAdditionalServices({super.key});

  Widget _imageWidget() {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.memory(
            controller.selectedImageData.value!,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: controller.clearSelectedImage,
          child: Container(
            width: 20.w,
            height: 20.w,
            margin: EdgeInsets.only(top: 6.w, right: 6.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
            ),
            child: Center(
              child: Icon(
                Icons.close_rounded,
                size: 16.w,
                color: AppColors.text,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final header = SafeArea(
      bottom: false,
      child: Row(
        children: [
          GestureDetector(
            onTap: () => myRoutes.pop(),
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
          Spacer(flex: 1),
          Text(
            'Additional Services',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header,
              SizedBox(height: 36.h),

              // Title
              InputFieldVOne(
                title: 'Service Title',
                hintText: 'Your title goes here...',
                controller: controller.additionalTitleController,
              ),
              SizedBox(height: 24.h),

              // Description
              InputFieldVOne(
                title: 'Description',
                hintText: 'Your description goes here...',
                controller: controller.additionalDescriptionController,
                minLines: 4,
                maxLines: 4,
              ),
              SizedBox(height: 24.h),

              // Image
              Text(
                'Upload Image',
                style: TextStyle(
                  color: Color(0xff4A4A4A),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              GestureDetector(
                onTap: () async {
                  final image = await utils.pickImageFromGallery(
                    context: context,
                    limit: 1,
                  );
                  if (image == null) return;
                  final imageData = await image[0].readAsBytes();

                  controller.selectedPhoto.value = image[0];
                  controller.selectedImageData.value = imageData;
                },
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    radius: Radius.circular(10.r),
                    color: AppColors.primary.withOpacity(0.5),
                    strokeWidth: 1,
                    dashPattern: [6, 3],
                    borderPadding: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                  ),
                  child: Obx(
                    () => Container(
                      width: (1.sw - 40.w - 36.w) / 3,
                      height: (1.sw - 40.w - 36.w) / 3,
                      child: controller.selectedImageData.value == null
                          ? Center(
                              child: SvgPicture.asset(
                                'assets/icons/image_pick.svg',
                                width: 28.w,
                                height: 28.w,
                              ),
                            )
                          : _imageWidget(),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              // Price
              Text(
                'Price',
                style: TextStyle(
                  color: Color(0xff4A4A4A),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              Container(
                width: double.infinity,
                height: 48.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/dollar.svg',
                      height: 20.w,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: controller.priceController,
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: '00.00',
                          hintStyle: TextStyle(
                            color: AppColors.hintText,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Spacer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: // Confirm Button
      SafeArea(
        bottom: true,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.h),
          child: PrimaryButton(
            text: 'Confirm',
            onTap: () {
              final price = double.tryParse(controller.priceController.text);
              final newAdditional = CreateAdditional(
                title: controller.additionalTitleController.text,
                description: controller.additionalDescriptionController.text,
                price: price ?? 0.0,
                image: controller.selectedPhoto.value,
              );
              controller.additionalServices.add(newAdditional);
          
              controller.additionalTitleController.clear();
              controller.additionalDescriptionController.clear();
              controller.priceController.clear();
              controller.selectedPhoto.value = null;
              controller.selectedImageData.value = null;
              myRoutes.pop();
            },
          ),
        ),
      ),
    );
  }
}
