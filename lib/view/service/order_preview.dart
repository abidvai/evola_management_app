import 'dart:developer';

import 'package:evola/constants/app_colors.dart';
import 'package:evola/env.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/service/controller/book_now_controller.dart';
import 'package:evola/view/service/controller/service_detail_controller.dart';
import 'package:evola/widgets/google_map.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../model/home/service_deails_model.dart';
import '../../utils.dart' as utils;

class OrderPreviewScreen extends StatefulWidget {
  final ServicesDetailsModel servicesDetailsModel;
  final ServiceDetailsController serviceDetailsController;

  const OrderPreviewScreen({super.key, required this.servicesDetailsModel, required this.serviceDetailsController});

  @override
  State<OrderPreviewScreen> createState() => _OrderPreviewScreenState();
}

class _OrderPreviewScreenState extends State<OrderPreviewScreen> {
  late BookNowController bookNowController;

  String? _selectedDate;
  String? _selectedTime;
  GoogleMapLocation? _selectedLocation;

  @override
  void initState() {
    super.initState();
    bookNowController = Get.put(BookNowController());
  }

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

  @override
  Widget build(BuildContext context) {
    final additional = widget.servicesDetailsModel.additionals ?? [];

    final selectedAdditional = additional
        .where(
          (item) =>
              widget.serviceDetailsController.selectedAdditionalIds.contains(item.id),
        )
        .toList();

    print('selected from detailed screen ${widget.serviceDetailsController.selectedAdditionalIds.length}');

    final additionalPrice = selectedAdditional.fold<double>(0.0, (sum, item) {
      final p = double.tryParse(item.price!);
      return sum + p!;
    });

    final num = '50.99';
    final num1 = double.tryParse(num);
    print(num1.runtimeType);

    print('%%%%%%%%%%%%%%%%%%%%%%% ->>>>> $additionalPrice');


    final mainPrice =
        double.tryParse(widget.servicesDetailsModel.price.toString()) ?? 0.0;
    final totalPrice = mainPrice + additionalPrice;

    print(totalPrice);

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
                    // Date Picker
                    _bookInfoWidget(
                      image: 'assets/icons/calender.svg',
                      text: _selectedDate ?? 'Select Date',
                      onTap: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          firstDate: DateTime(1975),
                          lastDate: DateTime(2050),
                        );

                        if (pickedDate != null) {
                          setState(() {
                            _selectedDate =
                                "${pickedDate.year.toString().padLeft(4, '0')}-"
                                "${pickedDate.month.toString().padLeft(2, '0')}-"
                                "${pickedDate.day.toString().padLeft(2, '0')}";
                          });
                        }
                      },
                    ),

                    // Time Picker
                    _bookInfoWidget(
                      image: 'assets/icons/clock.svg',
                      text: _selectedTime ?? 'Select Time',
                      onTap: () async {
                        final pickedTime = await showTimePicker(
                          context: context,
                          initialTime: const TimeOfDay(hour: 9, minute: 0),
                          builder: (context, child) {
                            return Localizations.override(
                              context: context,
                              locale: const Locale('en', 'GB'), // Forces 24-hour format
                              child: MediaQuery(
                                data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
                                child: child!,
                              ),
                            );
                          },
                        );

                        if (pickedTime != null) {
                          final hour = pickedTime.hour.toString().padLeft(2, '0');
                          final minute = pickedTime.minute.toString().padLeft(2, '0');

                          setState(() {
                            _selectedTime = "$hour:$minute"; // 24h format guaranteed
                          });
                        }
                      },
                    ),


                    // Location Picker
                    _bookInfoWidget(
                      image: 'assets/icons/location.svg',
                      text: _selectedLocation?.name ?? 'Select Location',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) {
                              return GoogleMapScreen(
                                apiKey: EnvHandler.load().googleMapApiKey,
                                initialPosition: _selectedLocation?.position,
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
              _priceOption(
                feature: 'Main Service Price',
                price: widget.servicesDetailsModel.price,
              ),
              _priceOption(feature: 'Additional Price', price: additionalPrice),
              Container(
                width: double.infinity,
                height: 1,
                color: AppColors.border,
              ),
              SizedBox(height: 12.h),
              _priceOption(feature: 'Total', price: totalPrice),
              SizedBox(height: 56.h),

              // Confirm Button
              Obx(() {
                return PrimaryButton(
                  loading: bookNowController.isLoading.value,
                  text: 'Confirm',
                  backgroundColor: AppColors.text,
                  textStyle: TextStyle(
                    color: AppColors.surface,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () async {
                    if (_selectedDate == null ||
                        _selectedTime == null ||
                        _selectedLocation == null) {
                      utils.showCustomToast(
                        text: 'Date, Time and Location can\'t be null',
                      );
                      return;
                    }
                    await bookNowController.serviceBooking(
                      widget.servicesDetailsModel.id ?? 0,
                      widget.serviceDetailsController.selectedAdditionalIds,
                      _selectedTime!,
                      _selectedDate!,
                      _selectedLocation!.name,
                    );
                  },
                );
              }),
              SizedBox(height: 56.h),
            ],
          ),
        ),
      ),
    );
  }
}
