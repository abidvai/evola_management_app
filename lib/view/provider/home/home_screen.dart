import 'package:evola/common_widget/see_all_screen.dart';
import 'package:evola/view/provider/home/controller/my_service_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:path/path.dart';

import '../../../constants/app_colors.dart';
import '../../../routes.dart';
import 'controller/provider_home_controller.dart';

class ProviderHomeScreen extends StatelessWidget {
  ProviderHomeScreen({super.key});

  final HomeController homeController = Get.put(HomeController());

  Future<void> _refreshPage() async {
    homeController.fetchAnalytics();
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

  Widget _overviewWidget(HomeController homeController) {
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
                value:
                    homeController.analytics.value?.totalServices.toString() ??
                    '00',
                image: 'assets/icons/home/check.svg',
              ),
              _wrapWidget(
                name: 'Total Booking',
                value:
                    homeController.analytics.value?.totalBookings.toString() ??
                    '00',
                image: 'assets/icons/home/box.svg',
              ),
              _wrapWidget(
                name: 'Total Sales',
                value:
                    homeController.analytics.value?.totalCompleted.toString() ??
                    '00',
                image: 'assets/icons/home/filter.svg',
              ),
              _wrapWidget(
                name: 'Total Income',
                value:
                    homeController.analytics.value?.totalIncome.toString() ??
                    '00',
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
                      'Total Balance',
                      style: TextStyle(color: AppColors.text, fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  homeController.analytics.value?.totalIncome.toString() ??
                      '0.0',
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
            borderRadius: BorderRadius.circular(8.r),
            child: FadeInImage.assetNetwork(
              height: 48.h,
              width: 48.w,
              fit: BoxFit.cover,
              placeholder: 'assets/images/logo.png',
              image: image,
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

  Widget _activeOrderWidget(HomeController homeController) {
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
              // GestureDetector(
              //   onTap: () {
              //
              //   },
              //   child: Text(
              //     'See All',
              //     style: TextStyle(
              //       color: AppColors.primary,
              //       fontWeight: FontWeight.w600,
              //       fontSize: 14.sp,
              //     ),
              //   ),
              // ),
            ],
          ),
          SizedBox(height: 24.h),
          Column(
            children: [
              if (homeController
                  .analytics
                  .value!
                  .serviceAndActiveOrders!
                  .isEmpty)
                Text('No Active Order yet', style: TextStyle(color: AppColors.primary, fontSize: 14.sp, fontWeight: FontWeight.w600),),
              ...homeController.analytics.value?.serviceAndActiveOrders
                      ?.map(
                        (e) => _activeOrderItem(
                          image: e.coverPhoto ?? '',
                          name: e.title ?? '',
                          amount: e.totalOrders ?? 0,
                        ),
                      )
                      .toList() ??
                  [],
            ],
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
      child: SafeArea(
        bottom: false,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            child: Obx(() {
              if (homeController.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SafeArea(child: SizedBox(height: 20.h), bottom: false),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      'Hey ${homeController.analytics.value?.fullName ?? 'boss'} 👋',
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
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  _overviewWidget(homeController),
                  SizedBox(height: 24),
                  _activeOrderWidget(homeController),
                  SizedBox(height: 24),
                  _myServicesWidget(),
                  SizedBox(height: 48),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
