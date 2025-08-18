import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

class ProviderHomeScreen extends StatefulWidget {
  const ProviderHomeScreen({super.key});

  @override
  State<ProviderHomeScreen> createState() => _ProviderHomeScreenState();
}

class _ProviderHomeScreenState extends State<ProviderHomeScreen> {
  Future<void> _refreshPage() async {
    await Future.delayed(Duration(seconds: 2), () {
      return null;
    });
  }

  Widget _wrapWidget({
    required String image,
    required String name,
    required String value,
  }) {
    return Container(
      width: (1.sw - 80.w - 16.w) / 2,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Color(0xffF9F9F9),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(image, width: 24.w, height: 24.w),
          SizedBox(height: 12.h),
          Text(
            name,
            style: TextStyle(color: AppColors.text, fontSize: 14.sp),
          ),
          Text(
            value,
            style: TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.bold,
              fontSize: 24.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _overviewWidget() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            blurRadius: 20.w,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Activity & Services',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
          ),
          SizedBox(height: 24.h),
          Wrap(
            spacing: 16.w,
            runSpacing: 16.w,
            children: [
              _wrapWidget(
                name: 'Total Services',
                value: '10',
                image: 'assets/icons/home/check.svg',
              ),
              _wrapWidget(
                name: 'Total Services',
                value: '21',
                image: 'assets/icons/home/box.svg',
              ),
              _wrapWidget(
                name: 'Total Services',
                value: '10',
                image: 'assets/icons/home/filter.svg',
              ),
              _wrapWidget(
                name: 'Total Services',
                value: '\$2,799',
                image: 'assets/icons/home/dollar.svg',
              ),
            ],
          ),
          SizedBox(height: 16.w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Color(0xffF9F9F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/home/wallet.svg',
                      width: 20.w,
                      height: 20.w,
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      'Total Services',
                      style: TextStyle(color: AppColors.text, fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  '\$2,788 USD',
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.bold,
                    fontSize: 24.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _myServicesWidget() {
    return GestureDetector(
      onTap: () {
        myRoutes.push(CustomRouts.myServices);
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.w),
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 20.w,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/home/check.svg',
              width: 20.w,
              height: 20.w,
              color: AppColors.primary,
            ),
            SizedBox(width: 12.w),
            Text(
              'My Services',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _activeOrderItem({
    required String image,
    required String name,
    required int amount,
    bool bottomMargin = true,
  }) {
    return Container(
      width: double.infinity,
      margin: bottomMargin ? EdgeInsets.only(bottom: 18.h) : null,
      decoration: BoxDecoration(
        color: Color(0xffF9F9F9),
        borderRadius: BorderRadius.circular(10.r),
      ),
      padding: EdgeInsets.all(10.w),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: Image.asset(
              image,
              width: 56.w,
              height: 56.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              name,
              style: TextStyle(color: AppColors.text, fontSize: 14.sp),
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            width: 24.w,
            height: 24.w,
            decoration: BoxDecoration(
              color: Color(0xffEE942E),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                amount.toString(),
                style: TextStyle(
                  color: AppColors.surface,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _activeOrderWidget() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            blurRadius: 20.w,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Active Orders',
                style: TextStyle(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                ),
              ),
              GestureDetector(
                onTap: () {
                  //TODO:
                },
                child: Text(
                  'See All',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          _activeOrderItem(
            image: 'assets/images/temp/service_4.png',
            amount: 2,
            name: 'Creating services for home events',
          ),
          _activeOrderItem(
            image: 'assets/images/temp/service_5.png',
            amount: 1,
            name: 'Creating services for home events',
          ),
          _activeOrderItem(
            image: 'assets/images/temp/service_6.png',
            amount: 3,
            name: 'Creating services for home events',
          ),
          _activeOrderItem(
            image: 'assets/images/temp/service_1.png',
            amount: 1,
            name: 'Creating services for home events',
            bottomMargin: false,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LiquidPullToRefresh(
      onRefresh: _refreshPage,
      height: 124,
      showChildOpacityTransition: false,
      animSpeedFactor: 2.0,
      color: Color(0xffFBFBFB),
      backgroundColor: AppColors.border,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(child: SizedBox(height: 20.h), bottom: false),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  'Hey Danial 👋',
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                  ),
                ),
              ),
              SizedBox(height: 4),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  'Welcome back to your dashboard!',
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ),
              SizedBox(height: 24),
              _overviewWidget(),
              SizedBox(height: 24),
              _activeOrderWidget(),
              SizedBox(height: 24),
              _myServicesWidget(),
              SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}
