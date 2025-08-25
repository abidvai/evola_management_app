import 'dart:async';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:evola/utils.dart' as utils;
import 'package:shared_preferences/shared_preferences.dart';

class SignUpVerification extends StatefulWidget {
  final String email;
  const SignUpVerification({super.key, required this.email});

  @override
  State<SignUpVerification> createState() => _SignUpVerificationState();
}

class _SignUpVerificationState extends State<SignUpVerification> {
  String? otp;
  bool canSendCodeAgain = false;
  int _secondCounter = 59;
  int _minuteCounter = 1;
  bool _verifying = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    setState(() {
      _secondCounter = 59;
      _minuteCounter = 1;
      canSendCodeAgain = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondCounter == 0 && _minuteCounter == 0) {
          _timer?.cancel();
          canSendCodeAgain = true;
        } else {
          if (_secondCounter == 0) {
            _secondCounter = 59;
            _minuteCounter--;
          } else {
            _secondCounter--;
          }
        }
      });
    });
  }

  void verify() async {
    if (otp == null || otp!.length != 4) {
      utils.showCustomToast(text: 'Please enter the verification code');
      return;
    }

    setState(() {
      _verifying = true;
    });

    // final response = await utils.CustomHttp.patch(
    //   endpoint: '/auth/verify-user',
    //   needAuth: false,
    //   body: {"email": widget.emailAddress, "otp": otp},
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

    setState(() {
      _verifying = false;
    });

    final localStorage = await SharedPreferences.getInstance();
    final selectedRole = localStorage.getString('selected_role');
    if (selectedRole == 'customer') {
      myRoutes.push(CustomRouts.customerHome);
    } else {
      myRoutes.push(CustomRouts.selectProviderType);
    }
  }

  void resendCode() async {
    await utils.CustomHttp.patch(
      needAuth: false,
      endpoint: '/auth/resend-code',
      body: {"email": widget.email},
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
                      text: 'We\'ve sent a 4 digit code to your email ',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                    TextSpan(
                      text: widget.email,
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
                numberOfFields: 4,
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
                  otp = verificationCode;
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
                  GestureDetector(
                    onTap: () {
                      if (canSendCodeAgain) {
                        startTimer();
                        resendCode();
                      }
                    },
                    child: Text(
                      canSendCodeAgain
                          ? 'Resend'
                          : '${_minuteCounter < 10 ? '0$_minuteCounter' : _minuteCounter}:${_secondCounter < 10 ? '0$_secondCounter' : _secondCounter}',
                      style: TextStyle(
                        fontSize: 15,
                        color: canSendCodeAgain
                            ? AppColors.primary
                            : AppColors.hintText,
                        fontWeight: canSendCodeAgain
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 138.h),
              PrimaryButton(
                text: 'Confirm Code',
                onTap: verify,
                loading: _verifying,
              ),
              SizedBox(height: 80.h),
            ],
          ),
        ),
      ),
    );
  }
}
