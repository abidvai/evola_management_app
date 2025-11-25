import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/order_model/order_history_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/date_formatter.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/chat/chat_details.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../service/payment_method.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderHistoryModel orderHistoryModel;

  OrderDetailsScreen({super.key, required this.orderHistoryModel});

  final ChatDetailsController chatDetailsScreen = Get.put(ChatDetailsController());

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

  Widget _serviceSubOption({required Additional additionals}) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: CachedNetworkImage(
              width: 62.w,
              height: 46.h,
              imageUrl: orderHistoryModel.service?.coverPhoto ?? '',
              placeholder: (context, url) => Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                ),
              ),
              errorWidget: (context, url, error) => Icon(Icons.error),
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
                    additionals.title ?? '',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '\$${additionals.price.toString()}' ?? '',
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
                // maxLines: 4,
                // overflow: TextOverflow.ellipsis,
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
    final mainOfferPrice = orderHistoryModel.amount;
    final timeLeft = orderHistoryModel.eventDate?.difference(DateTime.now());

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
                        orderHistoryModel.service?.coverPhoto ?? '',
                        width: double.infinity,
                        height: 172.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    Text(
                      orderHistoryModel.service?.title ?? '',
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
                        ...?orderHistoryModel.additionals?.map((add) {
                          return _serviceSubOption(additionals: add);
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
                      time: orderHistoryModel.eventTime ?? '',
                      image: 'assets/icons/clock.svg',
                    ),
                    _infoOption(
                      feature: 'Event Date',
                      date: orderHistoryModel.eventDate,
                      image: 'assets/icons/calender.svg',
                    ),
                    _infoOption(
                      feature: 'Location',
                      location: orderHistoryModel.location,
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
                      feature: 'Payable Price',
                      price: mainOfferPrice,
                    ),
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
                    if (orderHistoryModel.status == 'Accepted')
                      Row(
                        children: [
                          Expanded(
                            child: PrimaryButton(
                              text: 'Payment',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => SelectPaymentMethod(orderId: orderHistoryModel.id!,),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    // else
                      // Row(
                      //   children: [
                      //     Expanded(
                      //       child: PrimaryButton(
                      //         text: 'Send Message',
                      //         onTap: () {
                      //           chatDetailsScreen.chatFirstTime(orderHistoryModel.user ?? 0);
                      //           //TODO: Go to chatDetails screen
                      //           Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailsScreen()));
                      //           // myRoutes.push(CustomRouts.chatDetails);
                      //         },
                      //       ),
                      //     ),
                      //   ],
                      // ),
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
