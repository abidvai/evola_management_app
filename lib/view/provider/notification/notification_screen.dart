import 'package:evola/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProviderNotificationScreen extends StatefulWidget {
  const ProviderNotificationScreen({super.key});

  @override
  State<ProviderNotificationScreen> createState() =>
      _ProviderNotificationScreenState();
}

class _ProviderNotificationScreenState
    extends State<ProviderNotificationScreen> {
  List<String> _options = ['All', 'Unread'];
  String _selectedOption = 'All';

  Widget _optionSelectorWidget() {
    return Row(
      spacing: 12.w,
      children: _options.map((item) {
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedOption = item;
            });
          },
          child: AnimatedContainer(
            duration: Duration(milliseconds: 272),
            padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 16.w),
            decoration: BoxDecoration(
              color: _selectedOption == item
                  ? AppColors.primary
                  : AppColors.border,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Text(
              item,
              style: TextStyle(
                color: _selectedOption == item
                    ? AppColors.surface
                    : AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _notificationItem({required String name, required String text}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26.r),
              child: Image.asset(
                'assets/images/temp/user_4.jpeg',
                width: 48.h,
                height: 48.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        '01.06.25',
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    text,
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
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
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 18.h),
            SafeArea(
              bottom: false,
              child: Text(
                'Notifications',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            _optionSelectorWidget(),
            SizedBox(height: 18.h),
            _notificationItem(
              name: 'Jhon Show',
              text: 'Accepted your custom offer',
            ),
            _notificationItem(
              name: 'Harry Potter',
              text: 'Want to go to hogwards'
            ),
            SizedBox(height: 72.h),
          ],
        ),
      ),
    );
  }
}
