import 'package:evola/constants/app_colors.dart';
import 'package:evola/env.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/custom_dropdown.dart';
import 'package:evola/widgets/google_map.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../utils.dart' as utils;
import '../../auth/controller/provider/provider_signup_controller.dart';
import 'controller/service_creation_controller.dart';

class CreateServiceScreen extends StatefulWidget {
  const CreateServiceScreen({super.key});

  @override
  State<CreateServiceScreen> createState() => _CreateServiceScreenState();
}

class _CreateServiceScreenState extends State<CreateServiceScreen> {
  final ProviderSignupController providerSignupController = Get.put(
    ProviderSignupController(),
  );
  final ServiceCreationController serviceCreationController = Get.put(
    ServiceCreationController(),
  );

  final _header = Row(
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
  );

  void _selectLocation() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return GoogleMapScreen(
            apiKey: EnvHandler.load().googleMapApiKey,
            initialPosition: serviceCreationController.selectedLocation == null
                ? null
                : serviceCreationController.selectedLocation!.position,
            onLocationSelect: (location) {
              setState(() {
                serviceCreationController.selectedLocation = location;
              });
              Navigator.of(context).pop();
            },
          );
        },
      ),
    );
  }

  Widget _timeSelectorWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'From Time',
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

            serviceCreationController.fromTime.value = time!.format(context);
            // setState(() {
            //   _fromTime = time!.format(context);
            // });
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
                Obx(() {
                  return Expanded(
                    child: Text(
                      serviceCreationController.fromTime.value.isEmpty
                          ? 'Select'
                          : serviceCreationController.fromTime.value!,
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }),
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
          'To Time',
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

            serviceCreationController.toTime.value = time!.format(context);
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
                Obx(() {
                  return Expanded(
                    child: Text(
                      serviceCreationController.toTime.value.isEmpty
                          ? 'Select'
                          : serviceCreationController.toTime.value,
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }),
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
      body: SafeArea(
        top: true,
        child: Container(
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
                  controller: serviceCreationController.titleController,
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
        
                  String selectedOption =
                      serviceCreationController.selectedCategoryName.value;
                  final categories = providerSignupController.categoryList;
                  final options = categories.map((e) => e.title ?? '').toList();
        
                  if (selectedOption.isEmpty ||
                      !options.contains(selectedOption)) {
                    if (options.isNotEmpty) {
                      selectedOption = options.first;
                      serviceCreationController.selectedCategoryName.value =
                          selectedOption;
                      serviceCreationController.selectedCategoryId.value =
                          categories.first.id ?? -1;
                    }
                  }
        
                  return CustomDropDown(
                    selectedOption:
                        serviceCreationController.selectedCategoryName.value,
                    options: providerSignupController.categoryList
                        .map((e) => e.title ?? '')
                        .toList(),
                    onChanged: (value) {
                      final selectedCategory = providerSignupController
                          .categoryList
                          .firstWhere((element) => element.title == value);
        
                      serviceCreationController.selectedCategoryName.value =
                          selectedCategory.title ?? '';
                      serviceCreationController.selectedCategoryId.value =
                          selectedCategory.id ?? -1;
                    },
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 24.w,
                      color: AppColors.hintText,
                    ),
                  );
                }),
        
                SizedBox(height: 24.h),
                Text(
                  'Select Type',
                  style: TextStyle(
                    color: Color(0xff4A4A4A),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Obx(() {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: RadioListTile(
                          groupValue: serviceCreationController.type.value,
                          value: 'Service',
                          onChanged: (value) {
                            serviceCreationController.type.value = value!;
                          },
                          title: Text('Service'),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                      Expanded(
                        child: RadioListTile(
                          groupValue: serviceCreationController.type.value,
                          value: 'Event',
                          onChanged: (value) {
                            serviceCreationController.type.value = value!;
                          },
                          title: Text('Event'),
                        ),
                      ),
                    ],
                  );
                }),
        
                SizedBox(height: 24.h),
                InputFieldVOne(
                  title: 'Description',
                  hintText: 'Your description goes here...',
                  controller: serviceCreationController.descriptionController,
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
                            serviceCreationController.selectedLocation == null
                                ? 'Select address'
                                : serviceCreationController
                                      .selectedLocation!
                                      .name,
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
                          keyboardType: TextInputType.number,
                          controller:
                              serviceCreationController.priceTagController,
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
                    if (serviceCreationController.selectedLocation == null ||
                        serviceCreationController.titleController.text.isEmpty ||
                        serviceCreationController
                            .priceTagController
                            .text
                            .isEmpty ||
                        serviceCreationController
                            .descriptionController
                            .text
                            .isEmpty ||
                        serviceCreationController.toTime.isEmpty ||
                        serviceCreationController.toTime.isEmpty ||
                        serviceCreationController.type.isEmpty) {
                      utils.showCustomToast(text: ' please select all fields');
                    } else {
                      myRoutes.push(CustomRouts.createServicePhotos);
                    }
                  },
                ),
                SizedBox(height: 96.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
