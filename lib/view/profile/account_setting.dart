import 'package:evola/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AccountSetting extends StatefulWidget {
  const AccountSetting({super.key});

  @override
  State<AccountSetting> createState() => _AccountSettingState();
}

class _AccountSettingState extends State<AccountSetting> {
  Widget _settingsItem({
    required String title,
    required String text,
    bool showEditOption = true,
    String editText = 'Edit',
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
            Text(
              editText,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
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
            _settingsItem(
              title: 'Email',
              text: 'danialpagla556@gmail.com',
              showEditOption: false,
            ),
            _settingsItem(
              title: 'Full name',
              text: 'Danial Pagla Smith',

            ),
            _settingsItem(
              title: 'Phone Number',
              text: '+1 25556 5585 99',
            ),
            _settingsItem(
              title: 'Password',
              text: '●●●●●●●●●●●●',
              editText: 'Change'
            ),
          ],
        ),
      ),
    );
  }
}
