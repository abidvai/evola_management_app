import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/payment_list.dart';
import 'package:evola/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentHistory extends StatefulWidget {
  const PaymentHistory({super.key});

  @override
  State<PaymentHistory> createState() => _PaymentHistoryState();
}

class _PaymentHistoryState extends State<PaymentHistory> {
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

  List<PaymentListModel> _paymentHistory = [
    PaymentListModel(
      title: 'Wedding Photography',
      paymentId: 'JHBVB932JHB324',
      method: PaymentMethod.stripe,
      amount: 1500,
    ),
    PaymentListModel(
      title: 'Wedding Photography',
      paymentId: 'JHBVB932JHB324',
      method: PaymentMethod.paypal,
      amount: 100,
    ),
    PaymentListModel(
      title: 'Wedding Photography',
      paymentId: 'JHBVB932JHB324',
      method: PaymentMethod.stripe,
      amount: 1500,
    ),
    PaymentListModel(
      title: 'Wedding Photography',
      paymentId: 'JHBVB932JHB324',
      method: PaymentMethod.stripe,
      amount: 1000,
    ),
    PaymentListModel(
      title: 'Wedding Photography',
      paymentId: 'JHBVB932JHB324',
      method: PaymentMethod.paypal,
      amount: 2500,
    ),
  ];

  Widget _paymentItemWidget(PaymentListModel item) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.w),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/${item.method.name}.svg',
            width: 36.w,
            height: 36.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'ID: ${item.paymentId}',
                  style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Text(
            '-\$${item.amount}',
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
              SizedBox(height: 36.h),
              ..._paymentHistory.map(_paymentItemWidget).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
