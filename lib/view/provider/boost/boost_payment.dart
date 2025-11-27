import 'package:evola/view/provider/boost/controller/boost_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../constants/app_colors.dart';
import '../../../routes.dart';
import '../../../widgets/primary_button.dart';


class BoostPaymentSelect extends StatelessWidget {
  final int planId;
  final int serviceId;

  BoostPaymentSelect({super.key, required this.planId, required this.serviceId});

  final BoostController boostController = Get.find<BoostController>();

  final _header = Row(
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
        'Payment Method',
        style: TextStyle(
          color: AppColors.text,
          fontSize: 24.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      Spacer(flex: 2),
    ],
  );

  Widget _optionWidget(String option) {
    return Obx(() {
      return GestureDetector(
        onTap: () {
          boostController.selectedMethod.value = option;
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(12.w),
          margin: EdgeInsets.only(bottom: 18.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/${option.toLowerCase()}.svg',
                width: 28.w,
                height: 28.w,
              ),
              SizedBox(width: 8.w),
              Text(
                option,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Container(
                width: 20.w,
                height: 20.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: boostController.selectedMethod.value == option
                    ? Center(
                  child: Container(
                    width: 14.w,
                    height: 14.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
                    : null,
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: true,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              _header,
              SizedBox(height: 36.h),
              ...boostController.paymentOptions
                  .map(_optionWidget)
                  .toList(),
              SizedBox(height: 236.h),
              SizedBox(height: 12.h),
              Spacer(),
              Obx(() {
                return PrimaryButton(
                  loading: boostController.isLoading.value,
                  text: 'Next',
                  backgroundColor: AppColors.text,
                  textStyle: TextStyle(
                    color: AppColors.surface,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () async {
                    //ToDO: select payment option
                    boostController.getPaymentUrl(planId, serviceId);
                  },
                );
              }),
              SizedBox(height: 26.h),
            ],
          ),
        ),
      ),
    );
  }
}
