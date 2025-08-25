import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _termsAgreed = false;

  bool _signingUp = false;
  String? _nameError;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signUp() async {
    if (_nameController.text.isEmpty) {
      setState(() {
        _nameError = '* Please enter your name';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _nameError = null;
        });
      });

      return;
    }

    if (_emailController.text.isEmpty) {
      setState(() {
        _emailError = '* Please enter your email address';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _emailError = null;
        });
      });

      return;
    }

    if (!utils.isValidEmail(_emailController.text)) {
      setState(() {
        _emailError = '* Please enter a valid email address';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _emailError = null;
        });
      });

      return;
    }

    if (_passwordController.text.isEmpty) {
      setState(() {
        _passwordError = '* Please enter your password';
      });

      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _passwordError = null;
        });
      });

      return;
    }

    if (!_termsAgreed) {
      utils.showCustomToast(
        text: 'Please agree to the terms and conditions to continue',
      );
      return;
    }

    setState(() {
      _signingUp = true;
    });

    // final response = await utils.CustomHttp.post(
    //   endpoint: '/auth/signup',
    //   needAuth: false,
    //   body: {
    //     "email": _emailController.text,
    //     "password": _passwordController.text,
    //     "fullName": _nameController.text,
    //   },
    // );

    // if (response.statusCode == 200) {
    //   myRoutes.push(
    //     '${CustomRouts.signUpVerification}?email=${_emailController.text}',
    //   );
    // }
    myRoutes.push(
      '${CustomRouts.signUpVerification}?email=${_emailController.text}',
    );

    setState(() {
      _signingUp = false;
    });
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
              InputFieldVOne(
                title: 'Full Name',
                hintText: 'Enter you name.',
                controller: _nameController,
                error: _nameError,
              ),
              SizedBox(height: 20.h),
              InputFieldVOne(
                title: 'Email',
                hintText: 'Enter you email.',
                controller: _emailController,
                error: _emailError,
              ),
              SizedBox(height: 20.h),
              InputFieldVOne(
                isPasswordField: true,
                title: 'Password',
                hintText: 'Enter your password.',
                controller: _passwordController,
                error: _passwordError,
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
                      child: Checkbox(
                        splashRadius: 0,
                        visualDensity: VisualDensity(
                          horizontal: 0,
                          vertical: 0,
                        ),
                        activeColor: AppColors.primary,
                        side: BorderSide(color: AppColors.primary, width: 1.5),
                        value: _termsAgreed,
                        onChanged: (value) {
                          setState(() {
                            _termsAgreed = value!;
                          });
                        },
                      ),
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
              PrimaryButton(
                text: 'Sign Up',
                onTap: _signUp,
                loading: _signingUp,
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
