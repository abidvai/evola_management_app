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
              SizedBox(height: 18.h),
              Container(
                width: double.infinity,
                height: 36.h,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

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
              _topContainer(),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
