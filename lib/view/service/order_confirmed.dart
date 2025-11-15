import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderConfirmed extends StatefulWidget {
  const OrderConfirmed({super.key});

  @override
  State<OrderConfirmed> createState() => _OrderConfirmedState();
}

class _OrderConfirmedState extends State<OrderConfirmed> {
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
              'Your Order request has been delivered',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 28.sp,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   spacing: 6.w,
            //   children: List.generate(3, (index) {
            //     return Container(
            //       width: 24.w,
            //       height: 6.w,
            //       decoration: BoxDecoration(
            //         color: index == 2 ? AppColors.primary : AppColors.border,
            //         borderRadius: BorderRadius.circular(4.r),
            //       ),
            //     );
            //   }),
            // ),
            SizedBox(height: 12.h),
            PrimaryButton(
              text: 'Order Page',
              backgroundColor: AppColors.text,
              textStyle: TextStyle(
                color: AppColors.surface,
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
              ),
              onTap: () {
                myRoutes.go(CustomRouts.customerHome);
              },
            ),
            SizedBox(height: 56.h),
          ],
        ),
      ),
    );
  }
}
