import 'package:evola/constants/app_colors.dart';
import 'package:evola/env.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/service/order_confirmed.dart';
import 'package:evola/view/service/payment_method.dart';
import 'package:evola/widgets/google_map.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;

import '../../model/home/service_deails_model.dart';

class OrderPreviewScreen extends StatefulWidget {
  final ServicesDetailsModel servicesDetailsModel;

  const OrderPreviewScreen({super.key, required this.servicesDetailsModel});

  @override
  State<OrderPreviewScreen> createState() => _OrderPreviewScreenState();
}

class _OrderPreviewScreenState extends State<OrderPreviewScreen> {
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
          'Order Preview',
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

  Widget _serviceInfo() {
    return Container(
      width: 1.sw - 40.w,
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff242424).withValues(alpha: 0.1),
            offset: Offset(0, 8.h),
            blurRadius: 25,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              widget.servicesDetailsModel.coverPhoto ?? '',
              width: 112.w,
              height: 78.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.servicesDetailsModel.title ?? '',
                  style: TextStyle(
                    color: AppColors.hintText,
                    fontSize: 14.sp,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '\$${widget.servicesDetailsModel.price ?? '0'}',
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bookInfoWidget({
    required String image,
    required String text,
    Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(
              image,
              width: 20.w,
              height: 20.w,
              fit: BoxFit.contain,
              color: AppColors.text,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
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

  int? _selectedDate;
  String? _selectedTime;
  GoogleMapLocation? _selectedLocation;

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
              SizedBox(height: 18.h),
              _serviceInfo(),
              SizedBox(height: 36.h),
              Text(
                'Booking Info',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  children: [
                    _bookInfoWidget(
                      image: 'assets/icons/calender.svg',
                      text: _selectedDate == null
                          ? 'Select Date'
                          : utils.prettyDate(_selectedDate!),
                      onTap: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          firstDate: DateTime(1975),
                          lastDate: DateTime(2050),
                        );

                        if (pickedDate != null) {
                          setState(() {
                            _selectedDate = pickedDate.millisecondsSinceEpoch;
                          });
                        }
                      },
                    ),
                    _bookInfoWidget(
                      image: 'assets/icons/clock.svg',
                      text: _selectedTime ?? 'Select Time',
                      onTap: () async {
                        final pickedTime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay(hour: 9, minute: 0),
                        );

                        if (pickedTime != null) {
                          setState(() {
                            _selectedTime = pickedTime.format(context);
                          });
                        }
                      },
                    ),
                    _bookInfoWidget(
                      image: 'assets/icons/location.svg',
                      text: _selectedLocation == null
                          ? 'Select Location'
                          : _selectedLocation!.name,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) {
                              return GoogleMapScreen(
                                apiKey: EnvHandler.load().googleMapApiKey,
                                initialPosition: _selectedLocation == null
                                    ? null
                                    : _selectedLocation!.position,
                                onLocationSelect: (location) {
                                  setState(() {
                                    _selectedLocation = location;
                                  });
                                  Navigator.of(context).pop();
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Pricing',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 18.h),
              _priceOption(feature: 'Main Service Price', price: widget.servicesDetailsModel.price),
              _priceOption(feature: 'Additional Price', price: 20),
              Container(
                width: double.infinity,
                height: 1,
                color: AppColors.border,
              ),
              SizedBox(height: 12.h),
              _priceOption(feature: 'Total', price: 200),
              SizedBox(height: 56.h),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   spacing: 6.w,
              //   children: List.generate(3, (index) {
              //     return Container(
              //       width: 24.w,
              //       height: 6.w,
              //       decoration: BoxDecoration(
              //         color: index == 0 ? AppColors.primary : AppColors.border,
              //         borderRadius: BorderRadius.circular(4.r),
              //       ),
              //     );
              //   }),
              // ),
              SizedBox(height: 12.h),
              PrimaryButton(
                text: 'Confirm',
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
