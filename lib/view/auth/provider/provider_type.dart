import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../controller/provider/provider_signup_controller.dart';

class ProviderTypeScreen extends StatefulWidget {
  const ProviderTypeScreen({super.key});

  @override
  State<ProviderTypeScreen> createState() => _ProviderTypeScreenState();
}

class _ProviderTypeScreenState extends State<ProviderTypeScreen> {
  final ProviderSignupController controller = Get.put(
    ProviderSignupController(),
  );
  String _selectedRole = 'individual';

  Widget _roleItem({
    required String type,
    required String image,
    required String name,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRole = type;
        });
      },
      child: Container(
        width: .6.sw,
        height: .45.sw,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(
            color: _selectedRole == type ? AppColors.primary : AppColors.border,
            width: _selectedRole == type ? 3 : 1,
          ),
          boxShadow: [
            if (_selectedRole != type)
              BoxShadow(
                color: Color(0xff242424).withValues(alpha: 0.1),
                blurRadius: 20,
              ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(image, width: .35.sw, height: .25.sw),
              SizedBox(height: 10.h),
              Text(
                name,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20.w),
        color: AppColors.surface,
        child: Column(
          children: [
            SizedBox(height: 112.h),
            Text(
              'Select a user type',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Join now to streamline you',
              style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
            ),
            SizedBox(height: 72.h),
            _roleItem(
              type: 'individual',
              image: 'assets/images/individual.png',
              name: 'As an Individual',
            ),
            SizedBox(height: 24.h),
            _roleItem(
              type: 'provider',
              image: 'assets/images/company.png',
              name: 'As an Company',
            ),
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Continue',
                onTap: () async {
                  controller.requestModel.userType = _selectedRole;
                  myRoutes.push(CustomRouts.selectTeamSize);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
