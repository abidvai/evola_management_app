import 'dart:async';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/auth/controller/customer/forgot_password_controller.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../constants/helper/App_helper.dart';
import '../../../services/endpoints/endPoints.dart';

class VerifyResetEmail extends StatelessWidget {
  VerifyResetEmail({super.key});

  final forgotController = Get.find<ForgotPasswordController>();

  void verify() async {
    if (forgotController.otp == null || forgotController.otp?.length != 6) {
      utils.showCustomToast(text: 'Please enter the verification code');
      return;
    }
    await forgotController.verifyOtp(forgotController.otp!);
  }

  void resendCode(BuildContext context) async {
    final userId = await AppHelper.instance.getUserId();
    final response = await utils.CustomHttp.post(
      endpoint: ApiEndPoints.enterEmail,
      needAuth: false,
      body: {'user_id': userId},
    );
    if (response.statusCode == 204) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('code resend to your email')));
    }
  }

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
                'Verify Email',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 24.sp,
                ),
              ),
              SizedBox(height: 12.h),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'We\'ve sent a 6 digit code to your email ',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                    TextSpan(
                      text: forgotController.emailController.text.toString(),
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              OtpTextField(
                numberOfFields: 6,
                cursorColor: AppColors.text,
                fillColor: AppColors.surface,
                filled: true,
                focusedBorderColor: AppColors.primary,
                enabledBorderColor: AppColors.border,
                showFieldAsBox: true,
                borderRadius: BorderRadius.circular(12.r),
                fieldWidth: 48.w,
                borderWidth: 1.5,
                fieldHeight: 48.w,
                textStyle: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                onCodeChanged: (String code) {},
                onSubmit: (String verificationCode) {
                  forgotController.otp = verificationCode;
                },
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Didn\'t get OTP?',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.hintText,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Obx(() {
                    return GestureDetector(
                      onTap: () {
                        if (forgotController.canSendCodeAgain.value) {
                          forgotController.startTimer();
                          resendCode(context);
                        }
                      },
                      child: Text(
                        forgotController.canSendCodeAgain.value
                            ? 'Resend'
                            : '${forgotController.minuteCounter.value < 10 ? '0${forgotController.minuteCounter.value}' : forgotController.minuteCounter.value}:${forgotController.secondCounter.value < 10 ? '0${forgotController.secondCounter.value}' : forgotController.secondCounter.value}',
                        style: TextStyle(
                          fontSize: 15,
                          color: forgotController.canSendCodeAgain.value
                              ? AppColors.primary
                              : AppColors.hintText,
                          fontWeight: forgotController.canSendCodeAgain.value
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    );
                  }),
                ],
              ),
              SizedBox(height: 138.h),
              Obx(() {
                return PrimaryButton(
                  text: 'Confirm Code',
                  onTap: verify,
                  loading: forgotController.isLoading.value,
                );
              }),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }
}
