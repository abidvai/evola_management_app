import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/customer/notification/controller/chat_notify_controller.dart';
import 'package:evola/view/customer/notification/widgets/book_notification.dart';
import 'package:evola/view/customer/notification/widgets/chat_item.dart';
import 'package:evola/view/customer/notification/widgets/notification_item.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CustomerNotificationScreen extends StatelessWidget {
  CustomerNotificationScreen({super.key});

  final ChatNotifyController chatNotifyController = Get.put(
    ChatNotifyController(),
  );
  final ChatDetailsController chatDetailsController = Get.put(
    ChatDetailsController(),
  );

  Widget _optionSelectorWidget() {
    return Obx(() {
      return Row(
        spacing: 12.w,
        children: chatNotifyController.options.map((item) {
          return GestureDetector(
            onTap: () {
              chatNotifyController.selectedOption.value = item;
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 272),
              padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 16.w),
              decoration: BoxDecoration(
                color: chatNotifyController.selectedOption.value == item
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Text(
                item,
                style: TextStyle(
                  color: chatNotifyController.selectedOption.value == item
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
    });
  }

  Widget _notificationItem() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 12.h, top: 20.h),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 18.h),
          SafeArea(
            bottom: false,
            top: true,
            child: Text(
              'Messages',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 28.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          _optionSelectorWidget(),
          SizedBox(height: 28.h),

          Expanded(
            child: Obx(() {
              switch (chatNotifyController.selectedOption.value) {
                case 'All':
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Conversations',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        if (chatNotifyController.isLoading.value)
                          CircularProgressIndicator()
                        else
                          ...chatNotifyController.conversationList
                              .map(
                                (e) => ChatItem(
                              chats: e,
                            ),
                          )
                              .toList(),
                      ],
                    ),
                  );
                case 'Notifications':
                  return SingleChildScrollView(child: _notificationItem());
                default:
                  return Text('None bro default');
              }
            }),
          ),
        ],
      ),
    );
  }
}
