import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpacialBenefits extends StatefulWidget {
  const SpacialBenefits({super.key});

  @override
  State<SpacialBenefits> createState() => _SpacialBenefitsState();
}

class _SpacialBenefitsState extends State<SpacialBenefits> {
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
          'Spacial Benefits',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  Widget _benefitItems({required String title, required String details}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 18.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Icon(
              Icons.done_all_rounded,
              size: 20.w,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  details,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  children: [
                    _header,
                    SizedBox(height: 36.h),
                    _benefitItems(
                      title: 'Mapping Room',
                      details: 'Dusting, vacuuming and mopping all rooms',
                    ),
                    _benefitItems(
                      title: 'Photography',
                      details: '200+ photos and video captures',
                    ),
                    _benefitItems(
                      title: 'Cleaning',
                      details: 'Cleaning all household items, and other stuffs',
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    PrimaryButton(
                      text: 'Add',
                      onTap: () {
                        myRoutes.push(CustomRouts.addSpacialBenefits);
                      },
                      leading: Icon(
                        Icons.add,
                        size: 20.w,
                        color: AppColors.primary,
                      ),
                      backgroundColor: Color(0xffF9F4FF),
                      textStyle: TextStyle(
                        color: AppColors.primary,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    PrimaryButton(
                      text: 'Confirm Create',
                      onTap: () {
                        myRoutes.go(CustomRouts.providerHome);
                      },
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
