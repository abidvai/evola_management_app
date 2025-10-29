import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/payment_list.dart';
import 'package:evola/model/personalizarion/payment_history_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/customer/controller/payment_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class PaymentHistory extends StatelessWidget {
  PaymentHistory({super.key});

  final PaymentHistoryController paymentHistoryController =
      Get.find<PaymentHistoryController>();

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
          'Payment History',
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


  Widget _paymentItemWidget(PaymentHistoryModel history) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.w),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          if (history.paymentMethod == 'Paypal')
            SvgPicture.asset(
              'assets/icons/paypal.svg',
              width: 36.w,
              height: 36.w,
            )
          else if (history.paymentMethod == 'Stripe')
            SvgPicture.asset(
              'assets/icons/stripe.svg',
              width: 36.w,
              height: 36.w,
            )
          else Icon(Icons.wallet, size: 36.w, color: AppColors.info,),


          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  history.service?.title ?? '',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h,),
                Text(
                  'Order ID: ${history.orderId ?? ''}',
                  style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Text(
            '-\$${history.amount}',
            style: TextStyle(color: AppColors.hintText, fontSize: 13.sp),
          ),
        ],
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _header,
              SizedBox(height: 6.h),
              Obx(() {
                if (paymentHistoryController.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                } else if (paymentHistoryController.paymentHistory.isEmpty) {
                  return SizedBox(
                    height: 1.sh - 200.h,
                    child: Center(child: Text('No Payment history')),
                  );
                } else {
                  return SizedBox(
                    height: 1.sh,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: paymentHistoryController.paymentHistory.length,
                      itemBuilder: (context, index) {
                        final history =
                            paymentHistoryController.paymentHistory[index];
                        return _paymentItemWidget(history);
                      },
                    ),
                  );
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}
