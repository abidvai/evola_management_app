import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/home/controller/my_service_controller.dart';
import 'package:evola/view/provider/home/model/provider_service_model.dart';
import 'package:evola/view/provider/message/controller/custom_offer_controller.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SelectServiceScreen extends StatelessWidget {
  final MyServiceController controller;
  final CustomOfferController customOfferController;

  SelectServiceScreen({
    super.key,
    required this.controller,
    required this.customOfferController
  });

  final _header = SafeArea(
    bottom: false,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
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
            'Select Service',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    ),
  );

  Widget _serviceWidget(ProviderServiceModel service) {
    return GestureDetector(
      onTap: () {
        customOfferController.selectedService.value = service;
      },
      child: Obx(() {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(10.w),
          margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 18.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Color(0xff242424).withValues(alpha: 0.1),
                blurRadius: 20.w,
              ),
            ],
            border: customOfferController.selectedService.value == service
                ? Border.all(color: AppColors.primary, width: 2.w)
                : null,
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  service.coverPhoto ?? '',
                  height: 80.w,
                  width: 112.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 18.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title ?? '',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      '\$${service.price}',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
        color: AppColors.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header,
            SizedBox(height: 36.h),
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: SingleChildScrollView(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      ...controller.approvedServiceList.map((service) {
                        return _serviceWidget(service);
                      }).toList(),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: PrimaryButton(
                disabled: customOfferController.selectedService.value == null,
                text: 'Custom Service',
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                onTap: () {
                  if (customOfferController.selectedService.value != null) {
                    // widget.onServiceSelect(customOfferController.selectedService.value!);
                    Navigator.of(context).pop();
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
