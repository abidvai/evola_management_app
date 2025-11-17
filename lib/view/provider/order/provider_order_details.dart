import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/date_formatter.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/provider/order/model/provider_order_list.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'controller/order_controller.dart';

class ProviderOrderDetails extends StatelessWidget {
  final ProviderOrderList orderList;

  ProviderOrderDetails({super.key, required this.orderList});

  final ProviderOrderController providerOrderController = Get.find<ProviderOrderController>();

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
          'Order Details',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  Widget _serviceSubOption(Additional additional) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.network(
              orderList.service?.coverPhoto ?? '',
              width: 62.w,
              height: 46.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    additional.title ?? '',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '\$${additional.price.toString()}' ?? '',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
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

  Widget _infoOption({
    required String image,
    required String feature,
    String? time,
    DateTime? date,
    String? location,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          SvgPicture.asset(image, width: 16.w, height: 16.w),
          SizedBox(width: 8.w),
          Text(
            feature,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Spacer(),
          if (time != null)
            Text(
              TimeFormatter.formatTime(time),
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          if (date != null)
            Text(
              DateFormatter.formatDate(date),
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          if (location != null)
            Expanded(
              child: Text(
                location,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }

  Widget _priceOption({required String feature, required dynamic price}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            feature,
            style: TextStyle(
              color: AppColors.hintText,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            '\$${price}',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mainServicePrice = orderList.service?.price ?? 0;

    final additionalsTotal =
        orderList.additionals
            ?.fold<double>(0, (sum, item) => sum + (item.price ?? 0))
            .toInt() ??
        0;

    final totalPrice = mainServicePrice + additionalsTotal;
    final timeLeft = orderList.eventDate?.difference(DateTime.now());

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header,
                    SizedBox(height: 18.h),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.network(
                        orderList.service?.coverPhoto ?? '',
                        width: double.infinity,
                        height: 172.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    Text(
                      orderList.service?.title ?? '',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 38.h),
                    Text(
                      'Included Services',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 18.h),

                    /// Aditionals
                    Column(
                      children: [
                        ...?orderList.additionals?.map((additional) {
                          return _serviceSubOption(additional);
                        }),
                      ],
                    ),

                    SizedBox(height: 18.h),
                    Container(
                      width: double.infinity,
                      height: 1,
                      color: AppColors.border,
                    ),
                    SizedBox(height: 36.h),
                    Text(
                      'Booking info',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 18.h),
                    _infoOption(
                      feature: 'Event Time',
                      time: orderList.eventTime ?? '',
                      image: 'assets/icons/clock.svg',
                    ),
                    _infoOption(
                      feature: 'Event Date',
                      date: orderList.eventDate,
                      image: 'assets/icons/calender.svg',
                    ),
                    _infoOption(
                      feature: 'Location',
                      location: orderList.location,
                      image: 'assets/icons/location.svg',
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Pricing',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    _priceOption(
                      feature: 'Main Service Price',
                      price: mainServicePrice,
                    ),
                    _priceOption(
                      feature: 'Additionals Price',
                      price: additionalsTotal,
                    ),
                    Container(
                      width: double.infinity,
                      height: 1,
                      color: AppColors.border,
                    ),
                    SizedBox(height: 12.h),
                    _priceOption(feature: 'Total', price: totalPrice),
                    SizedBox(height: 200.h),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              color: AppColors.surface,
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 18.w,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xffFFF8EF),
                        borderRadius: BorderRadius.circular(12.w),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Time Left',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '${timeLeft?.inDays ?? 0} Days left',
                            style: TextStyle(
                              color: Color(0xffF58E09),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    ?orderList.status == 'Pending'
                        ? Row(
                            children: [
                              Expanded(
                                child: Obx(() {
                                  return PrimaryButton(
                                    loading: providerOrderController.isLoading.value,
                                    backgroundColor: Color(0xFFFFE5E6),
                                    textStyle: TextStyle(
                                      color: Colors.red,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    text: 'Decline',
                                    onTap: () async {
                                      await providerOrderController.orderAcceptReject(orderList.id!, 'Cancelled');
                                      Navigator.pop(context);
                                    },
                                  );
                                }),
                              ),
                              SizedBox(width: 14.w),
                              Expanded(
                                child: Obx(() {
                                  return PrimaryButton(
                                    loading: providerOrderController.isLoading.value,
                                    text: 'Accept offer',
                                    onTap: () async {
                                      await providerOrderController.orderAcceptReject(orderList.id!, 'Accepted');
                                      Navigator.pop(context);
                                    },
                                  );
                                })
                              ),
                            ],
                          )
                        : null,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
