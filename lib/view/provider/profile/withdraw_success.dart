import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawSuccess extends StatefulWidget {
  const WithdrawSuccess({super.key});

  @override
  State<WithdrawSuccess> createState() => _WithdrawSuccessState();
}

class _WithdrawSuccessState extends State<WithdrawSuccess> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            Image.asset('assets/images/spark.png', width: .6.sw),
            SizedBox(height: 24.h),
            Text(
              'Your payment is successful',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 28.sp,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            PrimaryButton(
              text: 'Home Page',
              backgroundColor: AppColors.text,
              textStyle: TextStyle(
                color: AppColors.surface,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
              onTap: () {
                myRoutes.go(CustomRouts.providerHome);
              },
            ),
            SizedBox(height: 56.h),
          ],
        ),
      ),
    );
  }
}
