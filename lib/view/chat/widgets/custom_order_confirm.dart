import 'package:evola/constants/app_colors.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOrderConfirm extends StatefulWidget {
  const CustomOrderConfirm({super.key});

  @override
  State<CustomOrderConfirm> createState() => _CustomOrderConfirmState();
}

class _CustomOrderConfirmState extends State<CustomOrderConfirm> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 28.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      padding: EdgeInsets.all(12.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 24.h),
          Image.asset('assets/images/badge.png', width: 56.w),
          SizedBox(height: 18.h),
          Text(
            'Your order is Confirmed',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 24.h),
          PrimaryButton(
            backgroundColor: Color(0xffF8EFFF),
            text: 'Check Details',
            textStyle: TextStyle(
              color: AppColors.primary,

              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
