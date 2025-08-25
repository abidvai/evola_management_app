import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentWithdrawScreen extends StatefulWidget {
  const PaymentWithdrawScreen({super.key});

  @override
  State<PaymentWithdrawScreen> createState() => _PaymentWithdrawScreenState();
}

class _PaymentWithdrawScreenState extends State<PaymentWithdrawScreen> {
  final _header = SafeArea(
    bottom: false,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              myRoutes.pop();
            },
            child: Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.border,
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 16.w,
                  color: AppColors.text,
                ),
              ),
            ),
          ),
          Spacer(flex: 1),
          Text(
            'Payment & Withdraw',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          children: [
            _header,
            SizedBox(height: 18.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18.r),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xff242424).withValues(alpha: 0.1),
                    blurRadius: 20.w,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: 12.w,
                      horizontal: 12.w,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/wallet.svg',
                              color: AppColors.text,
                              width: 20.w,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Available Balance',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          '\$2,788 USD',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 18.w),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      vertical: 12.w,
                      horizontal: 12.w,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/dollar_circle.svg',
                              color: AppColors.text,
                              width: 20.w,
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'Total Income',
                              style: TextStyle(
                                color: AppColors.text,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          '\$3,538 USD',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Spacer(),
            SafeArea(
              child: PrimaryButton(
                text: 'Withdraw',
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                onTap: () {
                  myRoutes.push(CustomRouts.withdrawOption);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
