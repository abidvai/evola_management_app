import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/order_model/order_history_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/date_formatter.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/customer/order/controller/order_controller.dart';
import 'package:evola/view/customer/order/order_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:path/path.dart';

class OrderScreen extends StatelessWidget {
  OrderScreen({super.key});

  final OrderController orderController = Get.put(OrderController());

  Widget _optionSelectorWidget() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Obx(() {
        return Row(
          children: [
            SizedBox(width: 16.w),
            ...orderController.options.map((item) {
              return GestureDetector(
                onTap: () {
                  orderController.selectedOption.value = item;
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 272),
                  padding: EdgeInsets.symmetric(
                    vertical: 8.w,
                    horizontal: 16.w,
                  ),
                  margin: EdgeInsets.only(right: 12.w),
                  decoration: BoxDecoration(
                    color: orderController.selectedOption.value == item
                        ? AppColors.primary
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      color: orderController.selectedOption.value == item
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
    required String image,
    required String name,
    required DateTime date,
    required String time,
    required BuildContext context,
    required OrderHistoryModel orderHistoryModel,
    bool? accepted,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                OrderDetailsScreen(orderHistoryModel: orderHistoryModel),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 18.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
        ),
        padding: EdgeInsets.all(6.w),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: CachedNetworkImage(
                imageUrl: image,
                height: 160.h,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/calender.svg',
                        width: 16.w,
                        height: 16.w,
                        color: AppColors.hintText,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        DateFormatter.formatDate(date),
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      SvgPicture.asset(
                        'assets/icons/clock.svg',
                        width: 16.w,
                        height: 16.w,
                        color: AppColors.hintText,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        TimeFormatter.formatTime(time),
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14.sp,
                        ),
                      ),
                      Spacer(),

                      //TODO: payment functionality
                      ?accepted == true
                          ? ElevatedButton(
                              onPressed: () {},
                              child: Text(
                                'Pay',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black.withValues(alpha: 0.7),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                              ),
                            )
                          : null,
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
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
                switch (orderController.selectedOption.value) {
                  case 'Active':
                    return _activeOrder();
                  case 'Pending':
                    return _pendingOrder();
                  case 'Accepted':
                    return _acceptedOrder();
                  case 'Completed':
                    return _completeOrder();
                  case 'Cancelled':
                    return _CanceledOrder();
                  default:
                    return Text('None bro default');
                }
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _activeOrder() {
    return Obx(() {
      if (orderController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      final orders = orderController.filteredOrderList;

      if (orders.isEmpty) {
        return SizedBox(
          height: 1.sh - 300.h,
          child: Center(
            child: Text(
              'No ${orderController.selectedOption.value} orders found',
              style: TextStyle(color: Colors.grey, fontSize: 16.sp),
            ),
          ),
        );
      }

      return ListView.separated(
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: orders.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final order = orders[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: _orderItem(
              orderHistoryModel: order,
              context: context,
              time: order.eventTime ?? '',
              date: order.eventDate ?? DateTime.now(),
              image:
                  order.service?.coverPhoto ??
                  'assets/images/temp/service_6.png',
              name: order.service?.title ?? 'Unknown order',
            ),
          );
        },
      );
    });
  }

  Widget _pendingOrder() {
    return Obx(() {
      if (orderController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      final pendingList = orderController.filteredOrderList;

      if (pendingList.isEmpty) {
        return SizedBox(
          height: 1.sh - 300.h,
          child: Center(
            child: Text(
              'No ${orderController.selectedOption.value} orders found',
              style: TextStyle(color: Colors.grey, fontSize: 16.sp),
            ),
          ),
        );
      }

      return ListView.separated(
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: pendingList.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final pending = pendingList[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: _orderItem(
              context: context,
              orderHistoryModel: pending,
              time: pending.eventTime ?? '',
              date: pending.eventDate ?? DateTime.now(),
              image:
                  pending.service?.coverPhoto ??
                  'assets/images/temp/service_6.png',
              name: pending.service?.title ?? 'Unknown order',
            ),
          );
        },
      );
    });
  }

  Widget _acceptedOrder() {
    return Obx(() {
      if (orderController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      final completedList = orderController.filteredOrderList;

      if (completedList.isEmpty) {
        return SizedBox(
          height: 1.sh - 300.h,
          child: Center(
            child: Text(
              'No ${orderController.selectedOption.value} orders found',
              style: TextStyle(color: Colors.grey, fontSize: 16.sp),
            ),
          ),
        );
      }

      return ListView.separated(
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: completedList.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final completed = completedList[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: _orderItem(
              context: context,
              orderHistoryModel: completed,
              time: completed.eventTime ?? '',
              date: completed.eventDate ?? DateTime.now(),
              image:
                  completed.service?.coverPhoto ??
                  'assets/images/temp/service_6.png',
              name: completed.service?.title ?? 'Unknown order',
              accepted: true,
            ),
          );
        },
      );
    });
  }

  Widget _CanceledOrder() {
    return Obx(() {
      if (orderController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      final canceledOrderList = orderController.filteredOrderList;

      if (canceledOrderList.isEmpty) {
        return SizedBox(
          height: 1.sh - 300.h,
          child: Center(
            child: Text(
              'No ${orderController.selectedOption.value} orders found',
              style: TextStyle(color: Colors.grey, fontSize: 16.sp),
            ),
          ),
        );
      }

      return ListView.separated(
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: canceledOrderList.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final canceled = canceledOrderList[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: _orderItem(
              context: context,
              orderHistoryModel: canceled,
              time: canceled.eventTime ?? '',
              date: canceled.eventDate ?? DateTime.now(),
              image:
                  canceled.service?.coverPhoto ??
                  'assets/images/temp/service_6.png',
              name: canceled.service?.title ?? 'Unknown order',
            ),
          );
        },
      );
    });
  }

  Widget _completeOrder() {
    return Obx(() {
      if (orderController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      final completeList = orderController.filteredOrderList;

      if (completeList.isEmpty) {
        return SizedBox(
          height: 1.sh - 300.h,
          child: Center(
            child: Text(
              'No ${orderController.selectedOption.value} orders found',
              style: TextStyle(color: Colors.grey, fontSize: 16.sp),
            ),
          ),
        );
      }

      return ListView.separated(
        padding: EdgeInsets.zero,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: completeList.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final canceled = completeList[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: _orderItem(
              context: context,
              orderHistoryModel: canceled,
              time: canceled.eventTime ?? '',
              date: canceled.eventDate ?? DateTime.now(),
              image:
                  canceled.service?.coverPhoto ??
                  'assets/images/temp/service_6.png',
              name: canceled.service?.title ?? 'Unknown order',
            ),
          );
        },
      );
    });
  }
}
