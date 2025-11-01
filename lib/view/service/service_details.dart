import 'dart:ui';

import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/service/widgets/description_hide.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:evola/view/service/widgets/review.dart';
import 'package:evola/view/service/widgets/service_sub_option.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ServiceDetails extends StatefulWidget {
  final ServiceModel model;

  const ServiceDetails({super.key, required this.model});

  @override
  State<ServiceDetails> createState() => _ServiceDetailsState();
}

class _ServiceDetailsState extends State<ServiceDetails> {
  late bool _favorite = widget.model.favorite;

  ScrollController _scrollController = ScrollController();

  double coverOpacity = 0;

  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 50) {
        if (_showControls) {
          setState(() {
            _showControls = false;
          });
        }
      } else {
        if (!_showControls) {
          setState(() {
            _showControls = true;
          });
        }
      }

      if (_scrollController.offset > 320) return;

      setState(() {
        // coverOpacity = calculateScrollFactor(_scrollController.offset) * 1.1;
        coverOpacity = _scrollController.offset / 10;
      });
    });
  }

  double calculateScrollFactor(double a) {
    if (a <= 0) return 0;
    if (a >= 320) return 1;
    return a / 320;
  }

  Widget _ratingReviewBasic() {
    return Row(
      children: [
        Container(
          width: (1.sw - 40.w - 2.w) / 3,
          child: Column(
            children: [
              Text(
                widget.model.rating.toString(),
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
                'Verified Seller',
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
    );
  }

  Widget _includedWidget({required String title, required String description}) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.done_all_rounded, size: 16, color: AppColors.primary),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topInteractions() {
    return Container(
      width: double.infinity,
      height: 302.h,
      child: _showControls
          ? Column(
              children: [
                SafeArea(
                  bottom: false,
                  child: Row(
                    children: [
                      SizedBox(width: 16.w),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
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
                      Spacer(),
                      GlassContainer(
                        width: 40.w,
                        height: 40.w,
                        borderRadius: 20.r,
                        child: Center(
                          child: HeartBeatAnimation(
                            selected: _favorite,
                            selectedChild: SvgPicture.asset(
                              'assets/icons/heart_fill.svg',
                              width: 20.w,
                            ),
                            unselectedChild: SvgPicture.asset(
                              'assets/icons/heart.svg',
                              width: 20.w,
                            ),
                            duration: Duration(milliseconds: 212),
                            scale: 1.3,
                            onChange: () {
                              setState(() {
                                _favorite = !_favorite;
                              });
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                    ],
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GlassContainer(
                      padding: EdgeInsets.symmetric(
                        vertical: 4.w,
                        horizontal: 12.w,
                      ),
                      child: Text(
                        '1 / 20',
                        style: TextStyle(
                          color: AppColors.surface,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                  ],
                ),
                SizedBox(width: double.infinity, height: 36.h),
              ],
            )
          : null,
    );
  }

  Widget _profileWidget() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.border),
          bottom: BorderSide(color: AppColors.border),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(24.r),
            child: Image.asset(
              'assets/images/temp/user_1.jpg',
              width: 48.w,
              height: 48.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Robart Carlose',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Event host | 5 Years of experience',
                style: TextStyle(fontSize: 14.sp, color: AppColors.hintText),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _orderWidget() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(top: 18.h, left: 20.w, right: 20.w),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
          color: AppColors.surface,
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Text(
                '\$49',
                style: TextStyle(
                  color: AppColors.hintText,

                  fontSize: 21.sp,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                '\$32',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 21.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                'USD',
                style: TextStyle(color: AppColors.hintText, fontSize: 16.sp),
              ),
              Spacer(),
              PrimaryButton(
                text: 'Book Now',
                width: 156.w,
                height: 48.h,
                onTap: () {
                  myRoutes.push(CustomRouts.orderPreview);
                },
                textStyle: TextStyle(
                  color: AppColors.surface,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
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
          children: [
            Material(
              color: Colors.transparent,
              child: Hero(
                tag: widget.model.image,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: coverOpacity,
                    sigmaY: coverOpacity,
                  ),
                  child: Image.asset(
                    widget.model.image,
                    width: double.infinity,
                    height: 320.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  _topInteractions(),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28.r),
                        topRight: Radius.circular(28.r),
                      ),
                      color: AppColors.surface,
                    ),
                    padding: EdgeInsets.only(
                      left: 20.w,
                      right: 20.w,
                      top: 28.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          widget.model.title,
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        Text(
                          'Location: ul. Generała Ziętka Jerzego Mysłowice 41-412, New York',
                          style: TextStyle(
                            color: AppColors.hintText,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 36.h),
                        _ratingReviewBasic(),
                        SizedBox(height: 24.h),
                        _profileWidget(),
                        SizedBox(height: 24.h),
                        Text(
                          'Chose what you need',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        // ServiceSubOption(),
                        // ServiceSubOption(),
                        // ServiceSubOption(),
                        SizedBox(height: 24.h),
                        Text(
                          'What\'s Included?',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        _includedWidget(
                          title: 'Mapping Room',
                          description:
                              'Dusting, vacuuming, and mopping all rooms',
                        ),
                        _includedWidget(
                          title: 'Sanitization',
                          description:
                              'Bathroom sanitization (toilets, tubs, sinks, mirrors)',
                        ),
                        _includedWidget(
                          title: 'Cleaning',
                          description:
                              'Kitchen cleaning (counters, stovetops, exteriors of appliances)',
                        ),
                        _includedWidget(
                          title: 'Optional',
                          description:
                              'Interior windows, fridge, and oven cleaning',
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          'Description',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        DescriptionHidden(
                          description:
                              'is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.',
                        ),
                        SizedBox(height: 36.h),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ReviewWidget(
                              //   padding: EdgeInsets.only(right: 18.w),
                              // ),
                              // ReviewWidget(),
                              // ReviewWidget(
                              //   padding: EdgeInsets.only(left: 18.w),
                              //   border: null,
                              // ),
                            ],
                          ),
                        ),
                        SizedBox(height: 96.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _orderWidget(),
          ],
        ),
      ),
    );
  }
}
