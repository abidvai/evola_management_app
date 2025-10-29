import 'dart:io';

import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/profile/controller/profile_controller.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class AccountSetting extends StatefulWidget {
  AccountSetting({super.key});

  @override
  State<AccountSetting> createState() => _AccountSettingState();
}

class _AccountSettingState extends State<AccountSetting> {
  final ProfileController profileController = Get.find<ProfileController>();

  Widget _settingsItem({
    required String title,
    required String text,
    bool showEditOption = true,
    String editText = 'Edit',
    VoidCallback? onEditClick,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                text,
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
              ),
            ],
          ),
          Spacer(),
          if (showEditOption)
            SvgPicture.asset(
              'assets/icons/edit.svg',
              width: 14.w,
              height: 14.w,
            ),
          SizedBox(width: 6.w),
          if (showEditOption)
            GestureDetector(
              onTap: onEditClick,
              child: Text(
                editText,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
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
        child: Column(
          children: [
            SafeArea(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16.w,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                  Spacer(flex: 2),
                  Text(
                    'Account Settings',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(flex: 3),
                ],
              ),
            ),
            SizedBox(height: 18.h),
            profileController.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : _settingsItem(
                    title: 'Email',
                    text:
                        profileController.profileInfo.value?.emailAddress ?? '',
                    showEditOption: false,
                  ),
            Obx(() {
              return _settingsItem(
                title: 'Full name',
                text:
                    profileController.profileInfo.value?.fullName ??
                    'unknown name' ,
                onEditClick: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CustomModal(
                        controller: profileController.nameController,
                        title: 'Full name',
                        text:
                            profileController.profileInfo.value?.fullName ?? '',
                        limit: 32,
                        onTap: () {
                          profileController.updateName(
                            profileController.nameController.text
                                .trim()
                                .toString(),
                          );
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
              );
            }),
            Obx(() {
              return _settingsItem(
                title: 'Phone Number',
                text: profileController.profileInfo.value?.phoneNumber ?? '',
                onEditClick: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CustomModal(
                        controller: profileController.textController,
                        title: 'Phone Number',
                        text:
                            profileController.profileInfo.value?.phoneNumber ??
                            '+',
                        limit: 18,
                        onTap: () {
                          profileController.updatePhoneNumber(
                            profileController.textController.text
                                .trim()
                                .toString(),
                          );
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
              );
            }),
            _settingsItem(
              title: 'Password',
              text: '●●●●●●●●●●●●',
              editText: 'Change',
              onEditClick: () {
                myRoutes.push(CustomRouts.updatePassword);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CustomModal extends StatefulWidget {
  final String title;
  final String text;
  final int limit;
  final TextEditingController controller;
  final VoidCallback? onTap;

  const CustomModal({
    super.key,
    required this.limit,
    required this.text,
    required this.title,
    this.onTap,
    required this.controller,
  });

  @override
  State<CustomModal> createState() => _CustomModalState();
}

class _CustomModalState extends State<CustomModal> {
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    profileController.textController.text = widget.text;

    // setState(() {
    //   profileController.textCharCount = _textController.text.length;
    // });
    //
    // _textController.addListener(() {
    //   setState(() {
    //     _textCharCount = _textController.text.length;
    //   });
    // });
  }

  //
  // @override
  // void dispose() {
  //   _textController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: Container(
          width: 1.sw - 40.w,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            color: AppColors.surface,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  color: AppColors.hintText,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              InputFieldVOne(
                hintText: 'text',
                controller: widget.controller,
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${profileController.textCharCount.value}/${widget.limit}',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 36.h),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      text: 'Cancel',
                      height: 48.h,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      backgroundColor: AppColors.border,
                      textStyle: TextStyle(
                        color: AppColors.text,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: PrimaryButton(
                      text: 'Save',
                      height: 48.h,
                      onTap: widget.onTap,
                      backgroundColor: AppColors.text,
                      textStyle: TextStyle(
                        color: AppColors.surface,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
