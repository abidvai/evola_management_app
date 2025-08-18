import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProviderOrderScreen extends StatefulWidget {
  const ProviderOrderScreen({super.key});

  @override
  State<ProviderOrderScreen> createState() => _ProviderOrderScreenState();
}

class _ProviderOrderScreenState extends State<ProviderOrderScreen> {
  List<String> _options = ['Active', 'Req. Pending', 'Completed', 'Canceled'];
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
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 20,
            ),
          ],
        ),
        padding: EdgeInsets.all(6.w),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.asset(
                image,
                width: 112.w,
                height: 88.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.h),
            Expanded(
              child: Column(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: AppColors.text.withValues(alpha: 0.8),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 18.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$150',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '20 days left',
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
