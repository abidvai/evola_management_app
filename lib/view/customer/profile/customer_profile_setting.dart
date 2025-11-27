import 'dart:io';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/customer/controller/payment_history_controller.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/customer/notification/controller/chat_notify_controller.dart';
import 'package:evola/view/customer/order/controller/order_controller.dart';
import 'package:evola/view/profile/controller/profile_controller.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/widgets/image_uploader_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';


class CustomerProfileSetting extends StatefulWidget {
  const CustomerProfileSetting({super.key});

  @override
  State<CustomerProfileSetting> createState() => _CustomerProfileSettingState();
}

class _CustomerProfileSettingState extends State<CustomerProfileSetting> {
  final ProfileController profileController = Get.put(ProfileController());
  final PaymentHistoryController paymentHistoryController = Get.put(PaymentHistoryController());

  Widget _sellerPromptWidget() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 18.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Image.asset('assets/images/plane.png', width: 50.w, height: 50.w),
          SizedBox(width: 12.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Become a service provider',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Sell your service here!',
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _settingsOption({
    required String image,
    required String name,
    Gradient? background,
    bool showArrow = true,
    bool showBorder = true,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 18.w),
        decoration: BoxDecoration(
          border: showBorder ? Border.all(color: AppColors.border) : null,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                gradient:
                    background ??
                    LinearGradient(
                      colors: [Color(0xffB95DFF), Color(0xff842AC8)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                shape: BoxShape.circle,
              ),
              child: Center(child: SvgPicture.asset(image, width: 16.w)),
            ),
            SizedBox(width: 16.w),
            Text(
              name,
              style: TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
            Spacer(),
            if (showArrow)
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16.w,
                color: AppColors.deselected,
              ),
          ],
        ),
      ),
    );
  }

  Widget _customModal() {
    return Center(
      child: Container(
        width: 1.sw - 40.w,
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          color: AppColors.surface,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 18.h),
            SvgPicture.asset('assets/icons/logout_modal.svg', width: 108.w),
            SizedBox(height: 12.h),
            SizedBox(
              width: .7.sw,
              child: Text(
                'Are you sure, you want to log out?',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 36.h),
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    text: 'Log out',
                    height: 48.h,
                    onTap: () async {
                      await AppHelper.instance.clearAllPrefValue();
                      Get.delete<ProfileController>();
                      Get.delete<ChatNotifyController>(force: true);
                      Get.delete<FavouriteController>();
                      Get.delete<OrderController>();
                      Get.delete<ChatDetailsController>(force: true);
                      myRoutes.go(CustomRouts.splash);
                    },
                    backgroundColor: AppColors.text,
                    textStyle: TextStyle(
                      color: AppColors.surface,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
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
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(top: 12.h, bottom: 12.h),
                  child: Text(
                    'Profile',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 27.sp,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  // myRoutes.push(CustomRouts.customerProfile);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(28.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    children: [
                      Obx(() {
                        return ImageUploaderVOne(
                          defaultImage:
                              profileController.profileInfo.value?.photo ?? '',
                          height: 124.w,
                          currentImage:
                              profileController.profileInfo.value?.photo != null
                              ? NetworkImage(
                                  profileController.profileInfo.value!.photo!,
                                )
                              : null,
                          onImageSelected: (image) async {
                            profileController.profilePic.value = image;
                            profileController.uploadImage();
                          },
                        );
                      }),
                      SizedBox(height: 12.h),
                      Obx(() {
                        return Text(
                          profileController.profileInfo.value?.fullName ??
                              'Unknown name',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }),
                      Text(
                        profileController.profileInfo.value?.emailAddress ?? '',
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              _settingsOption(
                image: 'assets/icons/profile/account.svg',
                name: 'Account Settings',
                onTap: () {
                  myRoutes.push(CustomRouts.accountSettings);
                },
              ),
              _settingsOption(
                image: 'assets/icons/profile/notification.svg',
                name: 'Notifications',
                onTap: () {
                  myRoutes.push(CustomRouts.notificationSettings);
                },
              ),
              _settingsOption(
                image: 'assets/icons/profile/privacy.svg',
                name: 'Privacy & Policy',
                onTap: () {
                  myRoutes.push(CustomRouts.privacyPolicy);
                },
              ),
              _settingsOption(
                image: 'assets/icons/profile/clock.svg',
                name: 'Payment History',
                onTap: () async {
                  await paymentHistoryController.fetchPaymentHistory();
                  myRoutes.push(CustomRouts.paymentHistory);
                },
              ),
              _settingsOption(
                image: 'assets/icons/profile/logout.svg',
                name: 'Logout',
                showArrow: false,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return _customModal();
                    },
                  );
                },
                background: LinearGradient(
                  colors: [Color(0xffFF5D8B), Color(0xffC82AA0)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
