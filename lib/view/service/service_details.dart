import 'dart:ui';

import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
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

  Widget _topContainer() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Material(
          color: Colors.transparent,
          child: Hero(
            tag: widget.model.image,
            child: Image.asset(
              widget.model.image,
              width: double.infinity,
              height: 320.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: 320.h,
          child: Column(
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
              SizedBox(width: double.infinity, height: 54.h),
            ],
          ),
        ),
      ],
    );
  }

  ScrollController _scrollController = ScrollController();

  double coverOpacity = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 320) return;

      setState(() {
        coverOpacity = calculateScrollFactor(_scrollController.offset) * 1.1;
      });
    });
  }

  double calculateScrollFactor(double a) {
    if (a <= 0) return 0;
    if (a >= 320) return 1;
    return a / 320;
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
            _topContainer(),
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  IgnorePointer(
                    child: Container(
                      width: double.infinity,
                      height: 320.h - 36.h,
                      color: AppColors.white.withOpacity(coverOpacity),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.r),
                        topRight: Radius.circular(24.r),
                      ),
                      color: AppColors.surface,
                    ),
                    padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      top: 36.h,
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
                        ...List.generate(100, (index) {
                          return Text(
                            'Location: ul. Generała Ziętka Jerzego Mysłowice 41-412, New York',
                            style: TextStyle(
                              color: AppColors.hintText,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
