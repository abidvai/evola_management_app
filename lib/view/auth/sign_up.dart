import 'package:evola/constants/app_colors.dart';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/auth/controller/customer/signup_controller.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final signUpController = Get.put(SignupController());

  _signup() async {
    await signUpController.signup(
      signUpController.nameController.text.trim().toString(),
      signUpController.emailController.text.trim().toString(),
      signUpController.passwordController.text.toString(),
      signUpController.rePassword.text.toString(),
    );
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
              SizedBox(height: 74.h),
              Image.asset('assets/images/logo.png', width: 48.w),
              SizedBox(height: 24.h),
              Text(
                'Register New Account',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Hay! welcome back to the app',
                style: TextStyle(color: AppColors.deselected, fontSize: 14.sp),
              ),
              SizedBox(height: 20.h),
              Obx(
                () => InputFieldVOne(
                  title: 'Full Name',
                  hintText: 'Enter you name.',
                  controller: signUpController.nameController,
                  error: signUpController.nameError.value,
                ),
              ),
              SizedBox(height: 20.h),
              Obx(
                () => InputFieldVOne(
                  title: 'Email',
                  hintText: 'Enter you email.',
                  controller: signUpController.emailController,
                  error: signUpController.emailError.value,
                ),
              ),
              SizedBox(height: 20.h),
              Obx(
                () => InputFieldVOne(
                  isPasswordField: true,
                  title: 'Password',
                  hintText: 'Enter your password.',
                  controller: signUpController.passwordController,
                  error: signUpController.passwordError.value,
                ),
              ),
              SizedBox(height: 12.h),
              Obx(
                () => InputFieldVOne(
                  isPasswordField: true,
                  title: 'Re-write Password',
                  hintText: 'Enter your password.',
                  controller: signUpController.rePassword,
                  error: signUpController.rePasswordError.value,
                ),
              ),
              SizedBox(height: 12.h),
              SizedBox(
                width: double.infinity,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 24.w,
                      height: 24.w,
                      child: Obx(() {
                        return Checkbox(
                          splashRadius: 0,
                          visualDensity: VisualDensity(
                            horizontal: 0,
                            vertical: 0,
                          ),
                          activeColor: AppColors.primary,
                          side: BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                          value: signUpController.isTermedAgreed.value,
                          onChanged: (value) {
                            signUpController.isTermedAgreed.value = value!;
                          },
                        );
                      }),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'By using the Evola app you agree to our',
                              style: TextStyle(
                                color: AppColors.deselected,
                                fontSize: 12.sp,
                                height: 1.5,
                              ),
                            ),
                            WidgetSpan(child: SizedBox(width: 4.w)),
                            TextSpan(
                              text: 'Terms of Use',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 12.sp,
                                decoration: TextDecoration.underline,
                                height: 1.5,
                              ),
                            ),
                            WidgetSpan(child: SizedBox(width: 4.w)),
                            TextSpan(
                              text: 'and ',
                              style: TextStyle(
                                color: AppColors.deselected,
                                fontSize: 12.sp,
                                height: 1.5,
                              ),
                            ),
                            WidgetSpan(child: SizedBox(width: 4.w)),
                            TextSpan(
                              text: 'Privacy-Notice',
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: AppColors.text,
                                fontSize: 12.sp,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              Obx(
                () => PrimaryButton(
                  text: 'Sign Up',
                  onTap: _signup,
                  loading: signUpController.isLoading.value,
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 100.w, height: 1, color: AppColors.border),
                  SizedBox(width: 12.w),
                  Text(
                    'OR',
                    style: TextStyle(color: AppColors.border, fontSize: 12.sp),
                  ),
                  SizedBox(width: 12.w),
                  Container(width: 100.w, height: 1, color: AppColors.border),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Color(0xffF3F3F3),
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Row(
                        spacing: 12.w,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/apple.svg',
                            width: 24.w,
                          ),
                          Text(
                            'Apple',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 18.w),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Color(0xffF3F3F3),
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: Row(
                        spacing: 12.w,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            'assets/icons/google.svg',
                            width: 24.w,
                          ),
                          Text(
                            'Google',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Row(
                spacing: 8.w,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: TextStyle(
                      color: AppColors.deselected,
                      fontSize: 14.sp,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.signIn);
                    },
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}
