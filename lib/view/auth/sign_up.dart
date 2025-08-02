import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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
              InputFieldVOne(
                title: 'Email',
                hintText: 'Enter you email.',
                controller: TextEditingController(),
              ),
              SizedBox(height: 20.h),
              InputFieldVOne(
                isPasswordField: true,
                title: 'Password',
                hintText: 'Enter your password.',
                controller: TextEditingController(),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Forgot Password?',
                    style: TextStyle(color: AppColors.primary, fontSize: 16.sp),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              PrimaryButton(text: 'Login'),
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
                spacing: 12.w,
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
                      myRoutes.push(CustomRouts.signUp);
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: .8.sw,
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'By using the Evola app you agree to our',
                        style: TextStyle(
                          color: AppColors.deselected,
                          fontSize: 12.sp,
                        ),
                      ),
                      WidgetSpan(child: SizedBox(width: 4.w)),
                      TextSpan(
                        text: 'Terms of Use',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 12.sp,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      WidgetSpan(child: SizedBox(width: 4.w)),
                      TextSpan(
                        text: 'and ',
                        style: TextStyle(
                          color: AppColors.deselected,
                          fontSize: 12.sp,
                        ),
                      ),
                      WidgetSpan(child: SizedBox(width: 4.w)),
                      TextSpan(
                        text: 'Privacy-Notice',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: AppColors.text,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
