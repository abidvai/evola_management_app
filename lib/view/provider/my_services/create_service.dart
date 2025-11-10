import 'package:evola/constants/app_colors.dart';
import 'package:evola/env.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/provider/my_services/model/sevice_create_request_model.dart';
import 'package:evola/widgets/custom_dropdown.dart';
import 'package:evola/widgets/google_map.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';

import '../../auth/controller/provider/provider_signup_controller.dart';

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key});

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  int selectedCategoryId = -1;
  String selectedCategoryName = '';
  final ProviderSignupController providerSignupController = Get.put(ProviderSignupController());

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
          'Create Service',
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

  TextEditingController _titleController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();
  TextEditingController _priceTagController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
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
                    style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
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
                    style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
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
              InputFieldVOne(
                title: 'Service Title',
                hintText: 'Your title goes here...',
                controller: _titleController,
              ),
              SizedBox(height: 24.h),
              Text(
                'Service Category',
                style: TextStyle(
                  color: Color(0xff4A4A4A),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              Obx(() {
                if (providerSignupController.isCategory.value) {
                  return Center(child: CircularProgressIndicator());
                }

                if (providerSignupController.categoryList.isEmpty) {
                  return Text(
                    'No categories found',
                    style: TextStyle(color: AppColors.hintText),
                  );
                }

                return CustomDropDown(
                  selectedOption: providerSignupController.categoryList.first.title ?? '',
                  options: providerSignupController.categoryList
                      .map((e) => e.title ?? '')
                      .toList(),
                  onChanged: (value) {
                    final selectedCategory = providerSignupController.categoryList.firstWhere(
                          (element) => element.title == value,
                    );

                    setState(() {
                      selectedCategoryName = selectedCategory.title!;
                      selectedCategoryId = selectedCategory.id!;
                    });
                  },
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24.w,
                    color: AppColors.hintText,
                  ),
                );
              }),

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
                        controller: _priceTagController,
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
              PrimaryButton(
                text: 'Next',
                onTap: () {
                  // final price = double.tryParse(_priceTagController.text);
                  // ServiceCreateRequest = ServiceCreateRequest(
                  //     category: selectedCategoryId,
                  //     title: selectedCategoryName,
                  //     description: _descriptionController.text,
                  //     location: _selectedLocation.toString(),
                  //     placeId: '120.2',
                  //     latitude: latitude,
                  //     longitude: longitude,
                  //     timeFrom: _se,
                  //     timeTo: _t,
                  //     price: price ?? 0.0);
                  myRoutes.push(CustomRouts.createServicePhotos);
                },
              ),
              SizedBox(height: 96.h),
            ],
          ),
        ),
      ),
    );
  }
}
