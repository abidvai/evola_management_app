import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/order/model/provider_order_list.dart';
import 'package:evola/view/provider/order/provider_order_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'controller/order_controller.dart';

class ProviderOrderScreen extends StatelessWidget {
  ProviderOrderScreen({super.key});

  final ProviderOrderController providerOrderController = Get.put(
    ProviderOrderController(),
  );

  Widget _optionSelectorWidget() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Obx(() {
        return Row(
          children: [
            SizedBox(width: 16.w),
            ...providerOrderController.options.map((item) {
              return GestureDetector(
                onTap: () {
                  providerOrderController.selectedOption.value = item;
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 272),
                  padding: EdgeInsets.symmetric(
                    vertical: 8.w,
                    horizontal: 16.w,
                  ),
                  margin: EdgeInsets.only(right: 12.w),
                  decoration: BoxDecoration(
                    color: providerOrderController.selectedOption.value == item
                        ? AppColors.primary
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      color:
                          providerOrderController.selectedOption.value == item
                          ? AppColors.surface
                          : AppColors.text,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
            SizedBox(width: 16.w),
          ],
        );
      }),
    );
  }

  Widget _orderItem({
    required ProviderOrderList order,
    required BuildContext context,
  }) {
    final timeLeft = order.eventDate?.difference(DateTime.now());
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProviderOrderDetails(orderList: order),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 8.h, left: 16.h, right: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 20,
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: FadeInImage.assetNetwork(
                width: 105.w,
                height: 76.h,
                fit: BoxFit.cover,
                placeholder: 'assets/images/logo.png',
                image: order.service?.coverPhoto ?? '',
              ),
            ),
            SizedBox(width: 12.h),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.service?.title ?? '',
                    style: TextStyle(
                      color: AppColors.text.withValues(alpha: 0.8),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 14.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        order.amount ?? '0',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${timeLeft?.inDays.toString()} days left',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Text(
                    'Order',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              _optionSelectorWidget(),
              SizedBox(height: 24.h),
              Obx(() {
                if (providerOrderController.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }
                final order = providerOrderController.filteredList;
      
                if (order.isEmpty) {
                  return Center(
                    child: Text(
                      'No ${providerOrderController.selectedOption} order yet',
                    ),
                  );
                }
      
                return ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: order.length,
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 5.h);
                  },
                  itemBuilder: (context, index) {
                    return _orderItem(order: order[index], context: context);
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
