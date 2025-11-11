import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'controller/service_creation_controller.dart';

class AddSpacialBenefits extends StatelessWidget {
  AddSpacialBenefits({super.key});

  final ServiceCreationController controller =
      Get.find<ServiceCreationController>();

  final _header = SafeArea(
    bottom: false,
    child: Row(
      children: [
        GestureDetector(
          onTap: () {
            myRoutes.pop();
          },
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
          'Spacial Benefits',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: AppColors.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header,
            SizedBox(height: 36.h),
            InputFieldVOne(
              title: 'Service Title',
              hintText: 'Your title goes here...',
              controller: controller.benefitTitle,
            ),
            SizedBox(height: 24.h),
            InputFieldVOne(
              title: 'Description',
              hintText: 'Your description goes here...',
              controller: controller.benefitDescription,
              minLines: 4,
              maxLines: 4,
            ),
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Next',
                onTap: () {
                  final benefit = Benefit(
                    title: controller.benefitTitle.text,
                    description: controller.benefitDescription.text,
                  );
                  controller.benefitList.add(benefit);
                  controller.benefitTitle.clear();
                  controller.benefitDescription.clear();
                  myRoutes.pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
