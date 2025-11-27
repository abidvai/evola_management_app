import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/service/order_confirmed.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'controller/select_method_controller.dart';

class SelectPaymentMethod extends StatelessWidget {
  final int orderId;
  SelectPaymentMethod({super.key, required this.orderId});

  final SelectPaymentController selectPaymentController = Get.put(
    SelectPaymentController(),
  );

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
          'Payment Method',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 24.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  Widget _optionWidget(String option) {
    return Obx(() {
      return GestureDetector(
        onTap: () {
          selectPaymentController.selectedMethod.value = option;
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
                child: selectPaymentController.selectedMethod.value == option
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
              _header,
              SizedBox(height: 36.h),
              ...selectPaymentController.paymentOptions
                  .map(_optionWidget)
                  .toList(),
              SizedBox(height: 236.h),
              SizedBox(height: 12.h),
              Spacer(),
              Obx(() {
                return PrimaryButton(
                  loading: selectPaymentController.isLoading.value,
                  text: 'Next',
                  backgroundColor: AppColors.text,
                  textStyle: TextStyle(
                    color: AppColors.surface,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () async {
                    await selectPaymentController.getPaymentUrl(orderId);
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
