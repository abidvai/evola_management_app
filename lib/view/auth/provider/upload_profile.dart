import 'dart:io';
import 'dart:typed_data';

import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/provider/provider_signup_controller.dart';

class UploadProfileScreen extends StatefulWidget {
  const UploadProfileScreen({super.key});

  @override
  State<UploadProfileScreen> createState() => _UploadProfileScreenState();
}

class _UploadProfileScreenState extends State<UploadProfileScreen> {

  final ProviderSignupController controller = Get.find<ProviderSignupController>();

  File? _selectedImageFile;
  Uint8List? _selectedImageData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: AppColors.surface,
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => myRoutes.pop(),
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      margin: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: Color(0xffF3F3F3),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(Icons.arrow_back_ios_rounded, size: 16.w),
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.uploadCoverPhoto);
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
            ),
            SizedBox(height: 36.h),
            Text(
              'Upload Profile',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(flex: 2),
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  width: 178.w,
                  height: 178.w,
                  margin: EdgeInsets.only(bottom: 25.w),
                  decoration: BoxDecoration(
                    color: Color(0xffF9F4FF),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Center(
                    child: _selectedImageData == null
                        ? SvgPicture.asset(
                            'assets/icons/user.svg',
                            width: 64.w,
                            color: AppColors.primary,
                          )
                        : ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(22.r),
                            child: Image.memory(
                              _selectedImageData!,
                              width: 170.w,
                              height: 170.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    utils.showImagePickerOptions(context, (imageSource) async {
                      final imageFile = await utils.pickSingleImage(
                        context: context,
                        source: imageSource,
                      );
                      if (imageFile == null) return;
                      final imageData = await imageFile.readAsBytes();
                      setState(() {
                        _selectedImageFile = imageFile;
                        _selectedImageData = imageData;
                      });
                    });
                  },
                  child: Container(
                    width: 50.w,
                    height: 50.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surface,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xff242424).withValues(alpha: 0.1),
                          blurRadius: 20.w,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/gallery_plus.svg',
                        width: 24.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Spacer(flex: 3),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6.w,
              children: List.generate(4, (index) {
                return Container(
                  width: 24.w,
                  height: 6.w,
                  decoration: BoxDecoration(
                    color: index == 0 ? AppColors.primary : AppColors.border,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                );
              }),
            ),
            SizedBox(height: 12.h),
            SafeArea(
              top: false,
              child: PrimaryButton(
                disabled: _selectedImageData == null,
                text: 'Continue',
                onTap: () {
                  if (_selectedImageFile != null) {
                    controller.requestModel.photo = _selectedImageFile;
                    myRoutes.push(CustomRouts.uploadCoverPhoto);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
