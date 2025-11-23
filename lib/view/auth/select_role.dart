import 'package:evola/constants/app_colors.dart';
import 'package:evola/constants/helper/App_helper.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/auth/controller/customer/select_role_controller.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils.dart' as utils;

class SelectRoleScreen extends StatelessWidget {
  SelectRoleScreen({super.key});

  final selectRoleController = Get.put(SelectRoleController());

  Widget _roleItem({
    required String type,
    required String image,
    required String name,
  }) {
    return GestureDetector(
      onTap: () {
        selectRoleController.selectedRole.value = type;
      },
      child: Obx(() {
        return Container(
          width: .6.sw,
          height: .45.sw,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: selectRoleController.selectedRole.value == type
                  ? AppColors.primary
                  : AppColors.border,
              width: selectRoleController.selectedRole.value == type ? 3 : 1,
            ),
            boxShadow: [
              if (selectRoleController.selectedRole.value != type)
                BoxShadow(
                  color: Color(0xff242424).withValues(alpha: 0.1),
                  blurRadius: 20,
                ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(image, width: .35.sw, height: .25.sw),
                SizedBox(height: 10.h),
                Text(
                  name,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20.w),
        color: AppColors.surface,
        child: Column(
          children: [
            SizedBox(height: 112.h),
            Text(
              'Select a user type',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Join now to streamline you',
              style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
            ),
            SizedBox(height: 72.h),
            _roleItem(
              type: 'Buyer',
              image: 'assets/images/hands.png',
              name: 'Customer',
            ),
            SizedBox(height: 24.h),
            _roleItem(
              type: 'Seller',
              image: 'assets/images/paper_plane.png',
              name: 'Service provider',
            ),
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Continue',
                onTap: () async {
                  if(selectRoleController.selectedRole.value.isEmpty) {
                    utils.showCustomToast(text: 'Please select any user type');
                    return;
                  }
                  if (selectRoleController.selectedRole.value == 'Buyer') {
                    // await AppHelper.instance.setRole('Buyer');
                    myRoutes.push(CustomRouts.signIn);
                  } else {
                    // await AppHelper.instance.setRole('Seller');
                    // myRoutes.push(CustomRouts.workDetails);
                    myRoutes.push(CustomRouts.signIn);
                    // Navigator.push(context, MaterialPageRoute(builder: (_) => ProviderSignup()));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

