import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/auth/controller/customer/forgot_password_controller.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ResetPassword extends StatelessWidget {
  ResetPassword({super.key});

  final forgotController = Get.find<ForgotPasswordController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SafeArea(
                child: Row(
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
                  ],
                ),
              ),
              Text(
                'Reset Password',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 24.sp,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Chose a strong password with letters, numbers and symbols',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Obx(() {
                return InputFieldVOne(
                  isPasswordField: true,
                  title: 'Password',
                  hintText: 'Enter your password.',
                  controller: forgotController.passwordController,
                  error: forgotController.passwordError.value,
                );
              }),
              SizedBox(height: 20.h),
              Obx(() {
                return InputFieldVOne(
                  isPasswordField: true,
                  title: 'Confirm Password',
                  hintText: 'Re enter your password.',
                  controller: forgotController.confirmPasswordController,
                  error: forgotController.confirmPasswordError.value,
                );
              }),
              SizedBox(height: 36.h),
              Obx(() {
                return PrimaryButton(
                  text: 'Confirm',
                  onTap: () async {
                    await forgotController.resetPass(forgotController.confirmPasswordController.text.toString());
                    // myRoutes.go(CustomRouts.signIn);
                  },
                  loading: forgotController.isLoading.value,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
