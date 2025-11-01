import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/customer/home/widgets/popular_destination_card.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:evola/view/service/widgets/review.dart';
import 'package:evola/widgets/image_uploader_v_one.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProviderProfileScreen extends StatefulWidget {
  const ProviderProfileScreen({super.key});

  @override
  State<ProviderProfileScreen> createState() => _ProviderProfileScreenState();
}

class _ProviderProfileScreenState extends State<ProviderProfileScreen> {
  Widget _ratingReviewBasic() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Container(
            width: (1.sw - 40.w - 2.w) / 3,
            child: Column(
              children: [
                Text(
                  4.5.toString(),
                  style: TextStyle(
                    color: Color(0xffDF8506),
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Avg. Rating',
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
          Container(width: 1.w, height: 48.h, color: AppColors.border),
          Container(
            width: (1.sw - 40.w - 2.w) / 3,
            child: Column(
              children: [
                Image.asset(
                  'assets/images/verified.png',
                  width: 28.w,
                  height: 28.w,
                ),
                SizedBox(height: 6.h),
                Text(
                  'Verified',
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
          Container(width: 1.w, height: 48.h, color: AppColors.border),
          Container(
            width: (1.sw - 40.w - 2.w) / 3,
            child: Column(
              children: [
                Text(
                  '500+',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Reviews',
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader({required String name}) {
    return Container(
      margin: EdgeInsets.only(top: 36.h, bottom: 16.h, left: 20.w, right: 20.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () {
                  //TODO:
                },
                child: Text(
                  'See All',
                  style: TextStyle(color: AppColors.primary, fontSize: 14.sp),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<ServiceModel> _userServices = [
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_5.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_6.png',
      price: 150,
      rating: 4.5,
      title: 'Photography services',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_7.png',
      price: 200,
      rating: 4.5,
      title: 'Grooming expert',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_8.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24.r),
                          bottomRight: Radius.circular(24.r),
                        ),
                        child: Image.asset(
                          'assets/images/temp/service_4.png',
                          width: double.infinity,
                          height: 220.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 62.h),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    height: 220.h + 62.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ImageUploaderVOne(
                          showBorder: true,
                          defaultImage: 'assets/icons/user.svg',
                          height: 124.w,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: 36.w, left: 20.w),
                      child: GlassContainer(
                        width: 40.w,
                        height: 40.w,
                        borderRadius: 20.r,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 16.w,
                          color: AppColors.surface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              Text(
                'Danial Smith',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 24.h),
              _ratingReviewBasic(),
              _sectionHeader(name: 'Danial\'s Services'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 20.w),
                    ..._userServices.map((item) {
                      return PopularDestinationCard(model: item);
                    }).toList(),
                    SizedBox(width: 20.w),
                  ],
                ),
              ),
              _sectionHeader(name: 'Danial\'s Reviews'),
              SizedBox(height: 8.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 20.w),
                    // ReviewWidget(padding: EdgeInsets.only(right: 18.w)),
                    // ReviewWidget(),
                    // ReviewWidget(
                    //   padding: EdgeInsets.only(left: 18.w),
                    //   border: null,
                    // ),
                  ],
                ),
              ),
              SizedBox(height: 84.h),
            ],
          ),
        ),
      ),
    );
  }
}
