import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/profile/controller/change_pass_controller.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'controller/change_pass_controller.dart';

class UpdatePasswordScreen extends StatelessWidget {
  UpdatePasswordScreen({super.key});

  final ChangePassController changePassController = Get.put(
    ChangePassController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16.w,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  Spacer(flex: 2),
                  Text(
                    'Update Password',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(flex: 3),
                ],
              ),
            ),
            SizedBox(height: 36.h),
            Obx(() {
              return InputFieldVOne(
              hintText: 'Current Password',
              error: changePassController.currentError.value,
              controller: changePassController.currentPasswordController,
              isPasswordField: true,
              );
            }),
            SizedBox(height: 24.h),
            Obx(() {
              return InputFieldVOne(
                hintText: 'New Password',
                error: changePassController.newPassError.value,
                controller: changePassController.newPasswordController,
                isPasswordField: true,
              );
            }),
            SizedBox(height: 24.h),
            Obx(() {
              return InputFieldVOne(
                hintText: 'Confirm Password',
                error: changePassController.confirmError.value,
                controller: changePassController.confirmPasswordController,
                isPasswordField: true,
              );
            }),
            Spacer(),
            SafeArea(
              bottom: true,
              child: Obx(() {
                return PrimaryButton(
                  text: 'Update',
                  backgroundColor: AppColors.text,
                  textStyle: TextStyle(
                    color: AppColors.surface,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  loading: changePassController.isLoading.value,
                  onTap: () async {
                    changePassController.changePass(
                      changePassController.currentPasswordController.text
                          .trim()
                          .toString(),
                      changePassController.newPasswordController.text
                          .trim()
                          .toString(),
                      changePassController.confirmPasswordController.text
                          .trim()
                          .toString(),
                    );
                    Navigator.pop(context);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
