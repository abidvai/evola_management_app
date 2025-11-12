import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:evola/widgets/video_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'controller/service_creation_controller.dart';
import 'package:evola/utils.dart' as utils;

class CreateServicePhotos extends StatelessWidget {
  final ServiceCreationController controller =
      Get.find<ServiceCreationController>();

  CreateServicePhotos({super.key});

  Widget _imageWidget(int index) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.memory(
            controller.imageDataList[index]!,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: () => controller.clearImage(index),
          child: Container(
            width: 20.w,
            height: 20.w,
            margin: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: Icon(Icons.close_rounded, size: 16.w, color: AppColors.text),
          ),
        ),
      ],
    );
  }

  Widget _videoSelectorWidget() {
    return Obx(() {
      final videoCtrl = controller.videoController.value;

      if (videoCtrl == null) {
        return Center(
          child: SvgPicture.asset(
            'assets/icons/video_pick.svg',
            width: 56.w,
            height: 100,
            color: AppColors.primary.withOpacity(0.5),
          ),
        );
      }

      return Stack(
        alignment: Alignment.topRight,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: AspectRatio(
              aspectRatio: videoCtrl.value.aspectRatio,
              child: VideoPlayerWidget(
                controller: videoCtrl,
                aspectRatio: videoCtrl.value.aspectRatio,
                width: double.infinity,
              ),
            ),
          ),
          GestureDetector(
            onTap: controller.clearVideo,
            child: Container(
              width: 20.w,
              height: 20.w,
              margin: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 2,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Icon(
                Icons.close_rounded,
                size: 16.w,
                color: AppColors.text,
              ),
            ),
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final header = SafeArea(
      bottom: false,
      child: Row(
        children: [
          GestureDetector(
            onTap: () => myRoutes.pop(),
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

    final photoSize =
        (1.sw - 20.w * 2 - 18.w * 2) / 3; // exact 3 columns with spacing

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                header,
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

                    controller.videoController.value =
                        VideoPlayerController.file(video[0])..initialize();
                  },
                  child: DottedBorder(
                    options: RoundedRectDottedBorderOptions(
                      radius: Radius.circular(10.r),
                      color: AppColors.primary.withOpacity(0.5),
                      strokeWidth: 1,
                      dashPattern: [6, 3],
                    ),
                    child: _videoSelectorWidget(),
                  ),
                ),
                SizedBox(height: 36.h),
                Text(
                  'Cover Photo',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12.h),
                Obx(
                  () => GestureDetector(
                    onTap: () async {
                      final image = await utils.pickImageFromGallery(
                        context: context,
                        limit: 1,
                      );
                      if (image == null) return;
                      final imageData = await image[0].readAsBytes();

                      controller.coverPhoto.value = image[0];
                      controller.coverPhotoData.value = imageData;
                    },
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        radius: Radius.circular(10.r),
                        color: AppColors.primary.withOpacity(0.5),
                        strokeWidth: 1,
                        dashPattern: [6, 3],
                      ),
                      child: Container(
                        width: 100.w,
                        height: 100.h,
                        color: Colors.transparent,
                        child: controller.coverPhotoData.value == null
                            ? Center(
                                child: SvgPicture.asset(
                                  'assets/icons/image_pick.svg',
                                  width: 28.w,
                                  height: 28.w,
                                ),
                              )
                            : Stack(
                                alignment: Alignment.topRight,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10.r),
                                    child: Image.memory(
                                      controller.coverPhotoData.value!,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: controller.clearCoverPhoto,
                                    child: Container(
                                      width: 20.w,
                                      height: 20.w,
                                      margin: EdgeInsets.all(6.w),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.surface,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 2,
                                            offset: Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.close_rounded,
                                        size: 16.w,
                                        color: AppColors.text,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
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
                Obx(
                  () => Wrap(
                    spacing: 10.w,
                    runSpacing: 20.w,
                    children: List.generate(controller.profolioPhoto.length, (
                      index,
                    ) {
                      final item = controller.profolioPhoto[index];

                      return GestureDetector(
                        onTap: () async {
                          final image = await utils.pickImageFromGallery(
                            context: context,
                            limit: 1,
                          );
                          if (image == null) return;
                          final imageData = await image[0].readAsBytes();

                          controller.profolioPhoto[index] = image[0];
                          controller.imageDataList[index] = imageData;
                        },
                        child: DottedBorder(
                          options: RoundedRectDottedBorderOptions(
                            radius: Radius.circular(10.r),
                            color: AppColors.primary.withOpacity(0.5),
                            strokeWidth: 1,
                            dashPattern: [6, 3],
                          ),
                          child: Container(
                            width: photoSize,
                            height: photoSize,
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
                    }),
                  ),
                ),
                SizedBox(height: 72.h),
                PrimaryButton(
                  text: 'Next',
                  onTap: () {
                    if(controller.coverPhoto.value != null && controller.profolioPhoto.whereType<File>().isNotEmpty) {
                      myRoutes.push(CustomRouts.additionalServices);
                    }else {
                      utils.showCustomToast(text: 'please select cover photo and portfolio photos');
                    }
                  },
                ),
                SizedBox(height: 84.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
