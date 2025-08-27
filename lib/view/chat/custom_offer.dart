import 'package:evola/constants/app_colors.dart';
import 'package:evola/env.dart';
import 'package:evola/model/service.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/chat/select_service.dart';
import 'package:evola/widgets/google_map.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/utils.dart' as utils;

class CustomOfferScreen extends StatefulWidget {
  const CustomOfferScreen({super.key});

  @override
  State<CustomOfferScreen> createState() => _CustomOfferScreenState();
}

class _CustomOfferScreenState extends State<CustomOfferScreen> {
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
          'Custom Offer',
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

  TextEditingController _descriptionController = TextEditingController();
  TextEditingController _priceController = TextEditingController();

  ServiceModel? _selectedService;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _selectLocation() {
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
  }

  int? _selectedDate;
  String? _selectedTime;
  GoogleMapLocation? _selectedLocation;

  Widget _timeSelectorWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Time',
          style: TextStyle(
            color: Color(0xff4A4A4A),
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 6.h),
        GestureDetector(
          onTap: () async {
            final time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay(hour: 9, minute: 30),
            );

            setState(() {
              _selectedTime = time!.format(context);
            });
          },
          child: Container(
            width: (1.sw - 40.w - 12.w) / 2,
            height: 48.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/clock.svg',
                  width: 20.w,
                  color: AppColors.primary,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    _selectedTime == null ? 'Select' : _selectedTime!,
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _dateSelectorWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Date',
          style: TextStyle(
            color: Color(0xff4A4A4A),
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 6.h),
        GestureDetector(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              firstDate: DateTime(1980),
              lastDate: DateTime(2025),
              initialDate: DateTime.now(),
            );
            if (date == null) return;

            setState(() {
              _selectedDate = date.millisecondsSinceEpoch;
            });
          },
          child: Container(
            width: (1.sw - 40.w - 12.w) / 2,
            height: 48.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8.r),
              color: Colors.transparent,
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/calender.svg',
                  width: 20.w,
                  color: AppColors.primary,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    _selectedDate == null
                        ? 'Select'
                        : utils.prettyDate(_selectedDate!),
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _serviceWidget(ServiceModel service) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedService = service;
        });
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(10.w),
        margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 18.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Color(0xff242424).withValues(alpha: 0.1),
              blurRadius: 20.w,
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                service.image,
                height: 80.w,
                width: 112.w,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 18.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.title,
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    '\$${service.price}',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _clearEverything() {
    _selectedService = null;
    _descriptionController.clear();
    _priceController.clear();
    _selectedDate = null;
    _selectedTime = null;
    _selectedLocation = null;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header,
                    SizedBox(height: 36.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Select Service',
                          style: TextStyle(
                            color: Color(0xff4A4A4A),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return SelectServiceScreen(
                                    onServiceSelect: (service) {
                                      setState(() {
                                        _selectedService = service;
                                      });
                                    },
                                  );
                                },
                              ),
                            );
                          },
                          child: Text(
                            'Change',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),
              if (_selectedService == null)
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return SelectServiceScreen(
                            onServiceSelect: (service) {
                              setState(() {
                                _selectedService = service;
                              });
                            },
                          );
                        },
                      ),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 112.h,
                    margin: EdgeInsets.symmetric(horizontal: 20.w),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16.w),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xff242424).withValues(alpha: 0.1),
                          blurRadius: 20.r,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        'Select',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              if (_selectedService != null) _serviceWidget(_selectedService!),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.h),
                    InputFieldVOne(
                      title: 'Description',
                      hintText: 'Your description goes here...',
                      controller: _descriptionController,
                      minLines: 4,
                      maxLines: 4,
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Select Location',
                      style: TextStyle(
                        color: Color(0xff4A4A4A),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    GestureDetector(
                      onTap: _selectLocation,
                      child: Container(
                        width: double.infinity,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/location.svg',
                              width: 24.w,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                _selectedLocation == null
                                    ? 'Select address'
                                    : _selectedLocation!.name,
                                style: TextStyle(
                                  color: AppColors.hintText,
                                  fontSize: 14.sp,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    Row(
                      children: [
                        _timeSelectorWidget(),
                        SizedBox(width: 12.w),
                        _dateSelectorWidget(),
                      ],
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Price',
                      style: TextStyle(
                        color: Color(0xff4A4A4A),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      width: double.infinity,
                      height: 48.h,
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/dollar.svg',
                            height: 20.w,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: TextField(
                              controller: _priceController,
                              decoration: InputDecoration(
                                isDense: true,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                hintText: '00.00',
                                hintStyle: TextStyle(
                                  color: AppColors.hintText,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 48.h),
                    Row(
                      children: [
                        Expanded(
                          child: PrimaryButton(
                            text: 'Reset',
                            onTap: _clearEverything,
                            disabled: true,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: PrimaryButton(
                            text: 'Send Offer',
                            onTap: () {
                              myRoutes.pop();
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 96.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
