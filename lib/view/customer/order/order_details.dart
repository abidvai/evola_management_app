import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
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
          'Order Details',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  Widget _serviceSubOption() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 18.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.asset(
              'assets/images/temp/service_4.png',
              width: 72.w,
              height: 64.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dining Area and location.',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '200+ People capacity',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    '+ Photography',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoOption({
    required String image,
    required String feature,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          SvgPicture.asset(image, width: 16.w, height: 16.w),
          SizedBox(width: 8.w),
          Text(
            feature,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Spacer(),
          Text(
            value,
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
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header,
                    SizedBox(height: 18.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.asset(
                        'assets/images/temp/service_3.png',
                        width: double.infinity,
                        height: 172.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    Text(
                      'Open destination engagement and wedding hall, California',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 48.h),
                    Text(
                      'Included Services',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 18.h),
                    _serviceSubOption(),
                    _serviceSubOption(),
                    SizedBox(height: 18.h),
                    Container(
                      width: double.infinity,
                      height: 1,
                      color: AppColors.border,
                    ),
                    SizedBox(height: 36.h),
                    Text(
                      'Booking info',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 18.h),
                    _infoOption(
                      feature: 'Event Time',
                      value: '3:00 PM',
                      image: 'assets/icons/clock.svg',
                    ),
                    _infoOption(
                      feature: 'Event Date',
                      value: 'Mar 25, 2025',
                      image: 'assets/icons/calender.svg',
                    ),
                    _infoOption(
                      feature: 'Location',
                      value: '775 Rolling Green Rd.',
                      image: 'assets/icons/location.svg',
                    ),
                    SizedBox(height: 24.h),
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
                    SizedBox(height: 200.h),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              color: AppColors.surface,
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 18.w,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffFFF8EF),
                        borderRadius: BorderRadius.circular(12.w),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Time Left',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '20 Days',
                            style: TextStyle(
                              color: Color(0xffF58E09),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: PrimaryButton(
                            text: 'Send Message',
                            onTap: () {
                              myRoutes.push(CustomRouts.chatDetails);
                            },
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          width: 56.w,
                          height: 56.w,
                          decoration: BoxDecoration(
                            color: Color(0xffF6EFFF),
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/phone.svg',
                              width: 24.w,
                              height: 24.w,
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Container(
                          width: 56.w,
                          height: 56.w,
                          decoration: BoxDecoration(
                            color: Color(0xffF6EFFF),
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/support.svg',
                              width: 24.w,
                              height: 24.w,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
