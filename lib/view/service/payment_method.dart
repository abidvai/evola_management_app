import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/service/order_confirmed.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectPaymentMethod extends StatefulWidget {
  const SelectPaymentMethod({super.key});

  @override
  State<SelectPaymentMethod> createState() => _SelectPaymentMethodState();
}

class _SelectPaymentMethodState extends State<SelectPaymentMethod> {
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header,
              SizedBox(height: 36.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.all(12.w),
                child: RadioListTile(
                  value: ['a', 'b', 'c'],
                  groupValue: 'a',
                  onChanged: (value) {},
                ),
              ),
              SizedBox(height: 236.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6.w,
                children: List.generate(3, (index) {
                  return Container(
                    width: 24.w,
                    height: 6.w,
                    decoration: BoxDecoration(
                      color: index == 1 ? AppColors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  );
                }),
              ),
              SizedBox(height: 12.h),
              PrimaryButton(
                text: 'Next',
                backgroundColor: AppColors.text,
                textStyle: TextStyle(
                  color: AppColors.surface,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return OrderConfirmed();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 56.h),
            ],
          ),
        ),
      ),
    );
  }
}
