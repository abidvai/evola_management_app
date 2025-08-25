import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EnterResetEmail extends StatefulWidget {
  const EnterResetEmail({super.key});

  @override
  State<EnterResetEmail> createState() => _EnterResetEmailState();
}

class _EnterResetEmailState extends State<EnterResetEmail> {
  String? _emailError;

  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendVerificationCode() {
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

    myRoutes.push(
      '${CustomRouts.verifyEmail}?email=${_emailController.text}',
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
                'Enter Email',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 24.sp,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'We will send you a 4 digit verification code to verify that it\'s really you.',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              InputFieldVOne(
                title: 'Email',
                hintText: 'Enter you email.',
                controller: _emailController,
                error: _emailError,
              ),
              SizedBox(height: 36.h),
              PrimaryButton(text: 'Continue', onTap: _sendVerificationCode),
            ],
          ),
        ),
      ),
    );
  }
}
