import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/provider/provider_signup_controller.dart';

class TeamSizeScreen extends StatefulWidget {
  const TeamSizeScreen({super.key});

  @override
  State<TeamSizeScreen> createState() => _TeamSizeScreenState();
}

class _TeamSizeScreenState extends State<TeamSizeScreen> {
  final ProviderSignupController controller = Get.find<ProviderSignupController>();

  List<String> _sizeRange = ['5-10', '11-20', '21-30', '41-50', '100+'];
  String _selectedRange = '21-30';

  Widget _rangeItemWidget(String item) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRange = item;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 272),
        width: 0.5.sw,
        height: 44.h,
        margin: EdgeInsets.only(bottom: 18.h),
        decoration: BoxDecoration(
          color: _selectedRange == item ? AppColors.primary : Color(0xffF2F2F2),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Center(
          child: Text(
            item,
            style: TextStyle(
              color: _selectedRange == item ? AppColors.white : AppColors.text,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: AppColors.surface,
        child: Column(
          children: [
            SafeArea(
              bottom: false,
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
            SizedBox(height: 36.h),
            Text(
              'How big is your team?',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 36.h),
            ..._sizeRange.map(_rangeItemWidget).toList(),
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Continue',
                onTap: () {
                  controller.requestModel.teamSize = _selectedRange;
                  myRoutes.push(CustomRouts.uploadProfilePhoto);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
