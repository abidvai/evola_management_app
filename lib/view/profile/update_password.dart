import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  TextEditingController _currentPasswordController = TextEditingController();
  TextEditingController _newPasswordController = TextEditingController();
  TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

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
            InputFieldVOne(
              hintText: 'Current Password',
              controller: _currentPasswordController,
              isPasswordField: true,
            ),
            SizedBox(height: 24.h),
            InputFieldVOne(
              hintText: 'New Password',
              controller: _newPasswordController,
              isPasswordField: true,
            ),
            SizedBox(height: 24.h),
            InputFieldVOne(
              hintText: 'Confirm Password',
              controller: _confirmPasswordController,
              isPasswordField: true,
            ),
            Spacer(),
            SafeArea(
              child: PrimaryButton(
                text: 'Update',
                backgroundColor: AppColors.text,
                textStyle: TextStyle(
                  color: AppColors.surface,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () {
                  myRoutes.pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
