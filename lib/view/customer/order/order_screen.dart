import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  List<String> _options = ['Active', 'Pending', 'Completed', 'Canceled'];
  String _selectedOption = 'Active';

  Widget _optionSelectorWidget() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(width: 16.w),
          ..._options.map((item) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedOption = item;
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 272),
                padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 16.w),
                margin: EdgeInsets.only(right: 12.w),
                decoration: BoxDecoration(
                  color: _selectedOption == item
                      ? AppColors.primary
                      : AppColors.border,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Text(
                  item,
                  style: TextStyle(
                    color: _selectedOption == item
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
      ),
    );
  }

  Widget _orderItem({required String image, required String name}) {
    return GestureDetector(
      onTap: () {
        myRoutes.push(CustomRouts.orderDetails);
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
              child: Image.asset(
                image,
                width: double.infinity,
                height: 160.h,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Column(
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
                        'Mar 25',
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
                        '3:00 PM',
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14.sp,
                        ),
                      ),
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
    return Container(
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  _orderItem(
                    image: 'assets/images/temp/service_6.png',
                    name:
                        'Open destination engagement and wedding hall, California',
                  ),
                  _orderItem(
                    image: 'assets/images/temp/service_7.png',
                    name:
                        'Open destination engagement and wedding hall, California',
                  ),
                  _orderItem(
                    image: 'assets/images/temp/service_4.png',
                    name:
                        'Open destination engagement and wedding hall, California',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
