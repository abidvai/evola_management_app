import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/customer/notification/widgets/book_notification.dart';
import 'package:evola/view/customer/notification/widgets/chat_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomerNotificationScreen extends StatefulWidget {
  const CustomerNotificationScreen({super.key});

  @override
  State<CustomerNotificationScreen> createState() =>
      _CustomerNotificationScreenState();
}

class _CustomerNotificationScreenState
    extends State<CustomerNotificationScreen> {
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

  Widget _notificationItem() {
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
                          'Jhon D.',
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
                    'Sent you a custom offer!',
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
            _notificationItem(),
            _notificationItem(),
            SizedBox(height: 72.h),
          ],
        ),
      ),
    );
  }
}
