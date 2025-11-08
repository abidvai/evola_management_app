import 'package:evola/constants/app_colors.dart';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/auth/controller/customer/signIn_controller.dart';
import 'package:evola/view/auth/provider/provider_signup.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final signInController = Get.put(SignInController());

  // void _signIn() async {
  //
  // }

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
                'Let\'s get you in!',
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
              Obx(() {
                return InputFieldVOne(
                  title: 'Email',
                  hintText: 'Enter you email.',
                  controller: signInController.emailController,
                  error: signInController.emailError.value,
                );
              }),
              SizedBox(height: 20.h),
              Obx(() {
                return InputFieldVOne(
                  isPasswordField: true,
                  title: 'Password',
                  hintText: 'Enter your password.',
                  controller: signInController.passwordController,
                  error: signInController.passwordError.value,
                );
              }),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.enterEmail);
                    },
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              Obx(() {
                return PrimaryButton(
                  text: 'Sign In',
                  onTap: () async {
                    final localStorage = await SharedPreferences.getInstance();
                    final selectedRole = localStorage.getString(
                      'selected_role',
                    );
                    final result = await signInController.signIn(
                      signInController.emailController.text.toString(),
                      signInController.passwordController.text.toString(),
                    );
                    if(result == true) {
                      if (selectedRole == 'Buyer') {
                        myRoutes.go(CustomRouts.customerHome);
                      }else if(selectedRole == 'Seller') {
                        myRoutes.go(CustomRouts.providerHome);
                      }
                    }

                    // if (selectedRole == 'Buyer') {
                    //   _signIn();
                    // } else {
                    //   await signInController.signIn(
                    //     signInController.emailController.text.toString(),
                    //     signInController.passwordController.text.toString(),
                    //   );
                    // }
                  },
                  loading: signInController.isLoading.value,
                );
              }),
              SizedBox(height: 12.h),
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
              SizedBox(height: 18.h),
              Row(
                spacing: 10.w,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account?',
                    style: TextStyle(
                      color: AppColors.deselected,
                      fontSize: 14.sp,
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      final role = await AppHelper.instance.getRole();
                      if (role == 'Buyer') {
                        myRoutes.push(CustomRouts.signUp);
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProviderSignup()),
                        );
                      }
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
