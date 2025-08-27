import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _emailError;
  String? _passwordError;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() async {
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

    setState(() {
      _isLoading = true;
    });

    // final response = await utils.CustomHttp.post(
    //   endpoint: '/auth/login',
    //   needAuth: false,
    //   body: {
    //     "email": _emailController.text,
    //     "password": _passwordController.text,
    //   },
    // );

    // if (response.statusCode == 200) {
    //   SharedPreferences localStorage = await SharedPreferences.getInstance();
    //   final Map<String, dynamic> data = response.data;

    //   localStorage.setString('access_token', data['accessToken']);
    //   localStorage.setString('refresh_token', data['refreshToken']);
    //   localStorage.setInt(
    //     'access_token_valid_till',
    //     data['decodedData']['exp'],
    //   );
    //   final role = data['decodedData']['userRole'];
    //   localStorage.setString('role', role);
    //   localStorage.setString('user_id', data['decodedData']['userId']);

    //   myRoutes.push(CustomRouts.home);
    // }
    myRoutes.push(CustomRouts.customerHome);

    setState(() {
      _isLoading = false;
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
              PrimaryButton(
                text: 'Sign In',
                onTap: () async {
                  final localStorage = await SharedPreferences.getInstance();
                  final selectedRole = localStorage.getString('selected_role');
                  if (selectedRole == 'customer') {
                    myRoutes.push(CustomRouts.customerHome);
                  } else {
                    myRoutes.push(CustomRouts.providerHome);
                  }
                },
              ),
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
                    onTap: () {
                      myRoutes.push(CustomRouts.signUp);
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
