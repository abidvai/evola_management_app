import 'dart:io';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:evola/widgets/video_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:video_player/video_player.dart';

class CreateServicePhotos extends StatefulWidget {
  const CreateServicePhotos({super.key});

  @override
  State<CreateServicePhotos> createState() => _CreateServicePhotosState();
}

class _CreateServicePhotosState extends State<CreateServicePhotos> {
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
          'Upload Photos',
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

  List<File?> _imageList = [null, null, null, null, null, null, null];
  List<Uint8List?> _imageDataList = [null, null, null, null, null, null, null];

  Widget _imageWidget(int index) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.memory(
            _imageDataList[index]!,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _imageList[index] = null;
              _imageDataList[index] = null;
            });
          },
          child: Container(
            width: 20.w,
            height: 20.w,
            margin: EdgeInsets.only(top: 6.w, right: 6.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
            ),
            child: Center(
              child: Icon(
                Icons.close_rounded,
                size: 16.w,
                color: AppColors.text,
              ),
            ),
          ),
        ),
      ],
    );
  }

  VideoPlayerController? _videoController;

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Widget _videoSelectorWidget() {
    return Container(
      width: 1.sw - 40.w,
      height: ((1.sw - 40.w) * 9) / 16,
      color: Colors.transparent,
      child: _videoController == null
          ? Center(
              child: SvgPicture.asset(
                'assets/icons/video_pick.svg',
                width: 56.w,
                color: AppColors.primary.withValues(alpha: 0.5),
              ),
            )
          : Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: VideoPlayerWidget(
                    controller: _videoController!,
                    aspectRatio: _videoController!.value.aspectRatio,
                    width: 1.sw - 40.w,
                  ),
                ),
                GestureDetector(
                  onTap: () async {
                    _videoController!.dispose();
                    setState(() {
                      _videoController = null;
                    });
                  },
                  child: Container(
                    width: 20.w,
                    height: 20.w,
                    margin: EdgeInsets.only(top: 6.w, right: 6.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surface,
                    ),
                    child: Center(
                      child: Icon(
                        Icons.close_rounded,
                        size: 16.w,
                        color: AppColors.text,
                      ),
                    ),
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header,
              SizedBox(height: 36.h),
              Text(
                'Video',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12.h),
              GestureDetector(
                onTap: () async {
                  final video = await utils.pickVideoFromGallery(
                    context: context,
                    limit: 1,
                  );

                  if (video == null) return;

                  setState(() {
                    _videoController = VideoPlayerController.file(video[0])
                      ..initialize();
                  });
                },
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    radius: Radius.circular(10.r),
                    color: AppColors.primary.withValues(alpha: 0.5),
                    strokeWidth: 1,
                    dashPattern: [6, 3], // [dash length, gap length]
                    borderPadding: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                  ),
                  child: _videoSelectorWidget(),
                ),
              ),
              SizedBox(height: 36.h),
              Text(
                'Photos',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 12.h),
              Wrap(
                spacing: 18.w,
                runSpacing: 18.w,
                children: _imageList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;

                  return GestureDetector(
                    onTap: () async {
                      final image = await utils.pickImageFromGallery(
                        context: context,
                        limit: 1,
                      );


                      if (image == null) return;

                      final imageData = await image[0].readAsBytes();

                      setState(() {
                        _imageDataList[index] = imageData;
                        _imageList[index] = image[0];
                      });
                    },
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        radius: Radius.circular(10.r),
                        color: AppColors.primary.withValues(alpha: 0.5),
                        strokeWidth: 1,
                        dashPattern: [6, 3], // [dash length, gap length]
                        borderPadding: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                      ),
                      child: Container(
                        width: (1.sw - 40.w - 36.w) / 3,
                        height: (1.sw - 40.w - 36.w) / 3,
                        color: Colors.transparent,
                        child: item == null
                            ? Center(
                                child: SvgPicture.asset(
                                  'assets/icons/image_pick.svg',
                                  width: 28.w,
                                  height: 28.w,
                                ),
                              )
                            : _imageWidget(index),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 72.h),
              PrimaryButton(
                text: 'Next',
                onTap: () {
                  myRoutes.push(CustomRouts.additionalServices);
                },
              ),
              SizedBox(height: 84.h),
            ],
          ),
        ),
      ),
    );
  }
}
