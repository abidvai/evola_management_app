
import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/customer/notification/controller/chat_notify_controller.dart';
import 'package:evola/view/customer/notification/widgets/chat_item.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/view/provider/message/controller/provider_chat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProviderMessageScreen extends StatefulWidget {
  ProviderMessageScreen({super.key});

  @override
  State<ProviderMessageScreen> createState() => _ProviderMessageScreenState();
}

class _ProviderMessageScreenState extends State<ProviderMessageScreen> {
  late ChatDetailsController chatDetailsController;

  final ProviderChatController providerChatController = Get.put(
    ProviderChatController(),
  );

  final ChatNotifyController chatNotifyController = Get.put(ChatNotifyController());

  @override
  void initState() {
    super.initState();
    chatDetailsController = Get.put(
      ChatDetailsController(),
    );
  }


  Widget _optionSelectorWidget() {
    return Obx(() {
      return Row(
        spacing: 12.w,
        children: providerChatController.options.map((item) {
          return GestureDetector(
            onTap: () {
              providerChatController.selectedOption.value = item;
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 272),
              padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 16.w),
              decoration: BoxDecoration(
                color: providerChatController.selectedOption.value == item
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Text(
                item,
                style: TextStyle(
                  color: providerChatController.selectedOption.value == item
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
          SizedBox(height: 30.h),
          Expanded(
            child: Obx(() {
              switch (providerChatController.selectedOption.value) {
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
                        if (providerChatController.isLoading.value)
                          CircularProgressIndicator()
                        else
                          ...providerChatController.conversationList
                              .map((e) => ChatItem(chats: e))

                      ],
                    ),
                  );
                case 'Unread':
                  return Column(
                    children: [
                      // ...providerChatController.conversationList.map((e) {
                      //   if(e.)
                      // })
                    ],
                  );
                default:
                  return Text('No Data found!');
              }
            }),
          ),
        ],
      ),
    );
  }
}