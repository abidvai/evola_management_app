import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../utils.dart' as utils;
import 'controller/service_creation_controller.dart';

class SpacialBenefits extends StatelessWidget {
  SpacialBenefits({super.key});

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

  Widget _benefitItems(Benefit benefit) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10.h),
      margin: EdgeInsets.only(bottom: 18.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(width: 1.5, color: AppColors.primary),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Icon(
              Icons.done_all_rounded,
              size: 20.w,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  benefit.title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  benefit.description,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
          SizedBox(width: 6.w),
          GestureDetector(
            onTap: () {
              controller.benefitList.remove(benefit);
            },
            child: Padding(padding: EdgeInsets.only(top: 10.h),
            child: SvgPicture.asset('assets/icons/trash.svg', width: 22.w)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Obx(() {
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          _header,
                          SizedBox(height: 36.h),
                          ...controller.benefitList.map((e) {
                            return _benefitItems(e);
                          }),
                        ],
                      ),
                    );
                  }),
                ),
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.w),
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      PrimaryButton(
                        text: 'Add',
                        onTap: () {
                          if (controller.benefitList.length < 10) {
                            myRoutes.push(CustomRouts.addSpacialBenefits);
                          } else {
                            utils.showCustomToast(
                              text:
                                  'You can add only up to 10 benefits of service',
                            );
                          }
                        },
                        leading: Icon(
                          Icons.add,
                          size: 20.w,
                          color: AppColors.primary,
                        ),
                        backgroundColor: Color(0xffF9F4FF),
                        textStyle: TextStyle(
                          color: AppColors.primary,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Obx(() {
                        return PrimaryButton(
                          loading: controller.isLoading.value,
                          text: 'Confirm Create',
                          onTap: () async {
                            await controller.createService();
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
