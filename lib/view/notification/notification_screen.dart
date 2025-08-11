import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/notification/widgets/book_notification.dart';
import 'package:evola/view/notification/widgets/chat_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<String> _options = ['All', 'Messages', 'Notifications'];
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
                'Activity',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 12.h),
            _optionSelectorWidget(),
            SizedBox(height: 36.h),
            Text(
              'Pending Bookings',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 18.h),
            BookNotificationItem(),
            BookNotificationItem(),
            SizedBox(height: 18.h),
            Text(
              'Conversations',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 18.h),
            ChatItem(),
            ChatItem(),
            SizedBox(height: 18.h),
            Text(
              'Notifications',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 18.h),
          ],
        ),
      ),
    );
  }
}
