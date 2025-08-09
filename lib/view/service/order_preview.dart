import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class OrderPreviewScreen extends StatefulWidget {
  const OrderPreviewScreen({super.key});

  @override
  State<OrderPreviewScreen> createState() => _OrderPreviewScreenState();
}

class _OrderPreviewScreenState extends State<OrderPreviewScreen> {
  final _header = SafeArea(
    bottom: false,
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
          'Order Preview',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  Widget _serviceInfo() {
    return Container(
      width: 1.sw - 40.w,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            offset: Offset(0, 8.h),
            blurRadius: 25,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.asset(
              'assets/images/temp/service_3.png',
              width: 112.w,
              height: 78.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Wedding Photography services',
                  style: TextStyle(
                    color: AppColors.hintText,
                    fontSize: 14.sp,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '\$299',
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bookInfoWidget({
    required String image,
    required String text,
    Function()? onTap,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            SvgPicture.asset(
              image,
              width: 20.w,
              height: 20.w,
              fit: BoxFit.contain,
              color: AppColors.text,
            ),
            SizedBox(width: 12.w),
            Text(
              text,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceOption({required String feature, required int price}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            feature,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            '\$${price}',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header,
            SizedBox(height: 18.h),
            _serviceInfo(),
            SizedBox(height: 36.h),
            Text(
              'Booking Info',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Column(
                children: [
                  _bookInfoWidget(
                    image: 'assets/icons/calender.svg',
                    text: 'Select Date',
                  ),
                  _bookInfoWidget(
                    image: 'assets/icons/clock.svg',
                    text: 'Select Time',
                  ),
                  _bookInfoWidget(
                    image: 'assets/icons/location.svg',
                    text: 'Select Location',
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'Pricing',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 18.h),
            _priceOption(feature: '20+ Videos', price: 80),
            _priceOption(feature: 'Shorts', price: 20),
            _priceOption(feature: 'Unlimited Photos', price: 60),
            _priceOption(feature: 'Editing', price: 40),
            _priceOption(feature: 'Hourly charge', price: 99),
            Container(
              width: double.infinity,
              height: 1,
              color: AppColors.border,
            ),
            SizedBox(height: 12.h),
            _priceOption(feature: 'Total', price: 200), 
          ],
        ),
      ),
    );
  }
}
