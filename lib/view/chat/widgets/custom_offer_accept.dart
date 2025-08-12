import 'package:evola/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomOfferAccept extends StatefulWidget {
  const CustomOfferAccept({super.key});

  @override
  State<CustomOfferAccept> createState() => _CustomOfferAcceptState();
}

class _CustomOfferAcceptState extends State<CustomOfferAccept> {
  Widget _infoOption({
    required String image,
    required String feature,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          SvgPicture.asset(
            image,
            width: 20.w,
            height: 20.w,
            color: AppColors.text,
          ),
          SizedBox(width: 12.w),
          Text(
            value,
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      padding: EdgeInsets.all(12.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Offer Details',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            '1. Location in LA Tower \$250USD 2h\n2. Full catering 40 - \$20/plate\n3. Cleaning service - \$100\n4. Maintenance -  \$100',
            style: TextStyle(
              color: AppColors.text,
              height: 1.6,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 24.h),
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
          Row(children: [
            
          ],)
        ],
      ),
    );
  }
}
