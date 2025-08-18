import 'package:evola/constants/app_colors.dart';
import 'package:evola/widgets/primary_button.dart';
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
    return Column(
      children: [
        Text(
          'Seller sent you a custom offer.',
          style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
        ),
        SizedBox(height: 6.h),
        Container(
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
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                padding: EdgeInsets.all(12.w),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: Image.asset(
                        'assets/images/temp/service_5.png',
                        height: 72.w,
                        width: 84.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Destination wedding location service.',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '\$159.99',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      text: "Decline",
                      backgroundColor: Color(0xffFFE5E6),
                      textStyle: TextStyle(
                        color: Color(0xffDB3D40),
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: PrimaryButton(
                      text: "Accept Offer",
                      textStyle: TextStyle(
                        color: AppColors.surface,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 28.h),
      ],
    );
  }
}
