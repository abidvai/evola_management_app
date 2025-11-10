import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/custom_dropdown.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

import '../controller/provider/provider_signup_controller.dart';

class WorkDetailsScreen extends StatefulWidget {
  const WorkDetailsScreen({super.key});

  @override
  State<WorkDetailsScreen> createState() => _WorkDetailsScreenState();
}

class _WorkDetailsScreenState extends State<WorkDetailsScreen> {
  final ProviderSignupController controller =
      Get.find<ProviderSignupController>();

  TextEditingController _experienceController = TextEditingController();
  int? selectedCategoryId;
  String? selectedCategoryName;

  @override
  void dispose() {
    _experienceController.dispose();
    super.dispose();
  }

  List<File> _selectedFile = [];
  List<String> _selectedFileName = [];

  // String? selectedOption = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeArea(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => myRoutes.pop(),
                      child: Container(
                        width: 40.w,
                        height: 40.w,
                        margin: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: Color(0xffF3F3F3),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(Icons.arrow_back_ios_rounded, size: 16.w),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 36.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Upload Work Details',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 36.h),
              Text(
                'Select Category',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),

              Obx(() {
                if (controller.isCategory.value) {
                  return Center(child: CircularProgressIndicator());
                }

                if (controller.categoryList.isEmpty) {
                  return Text(
                    'No categories found',
                    style: TextStyle(color: AppColors.hintText),
                  );
                }

                return CustomDropDown(
                  selectedOption: controller.categoryList.first.title ?? '',
                  options: controller.categoryList
                      .map((e) => e.title ?? '')
                      .toList(),
                  onChanged: (value) {
                    final selectedCategory = controller.categoryList.firstWhere(
                      (element) => element.title == value,
                    );

                    setState(() {
                      selectedCategoryName = selectedCategory.title;
                      selectedCategoryId = selectedCategory.id;
                    });
                  },
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 24.w,
                    color: AppColors.hintText,
                  ),
                );
              }),

              SizedBox(height: 18.h),
              InputFieldVOne(
                title: 'Experience',
                hintText: 'eg. Years of experience',
                controller: _experienceController,
              ),
              SizedBox(height: 36.h),
              Text(
                'Upload Certifications',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 6.h),
              ..._selectedFileName.asMap().entries.map((entry) {
                final item = entry.value;
                final index = entry.key;

                return Container(
                  margin: EdgeInsets.only(bottom: 6.w),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // Spacer(),
                      SizedBox(width: 12.w),
                      GestureDetector(
                        onTap: () {
                          _selectedFile.removeAt(index);
                          _selectedFileName.removeAt(index);
                        },
                        child: Icon(
                          Icons.close,
                          size: 22,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              SizedBox(height: 6.h),
              GestureDetector(
                onTap: () async {
                  final List<AssetEntity>? result =
                      await AssetPicker.pickAssets(
                        context,
                        pickerConfig: AssetPickerConfig(
                          themeColor: AppColors.primary,
                          requestType: RequestType.all,
                          maxAssets: 3,
                        ),
                      );

                  if (result == null) return;

                  for (final asset in result) {
                    final file = await asset.file;
                    _selectedFile.add(file!);
                    _selectedFileName.add(asset.title!);
                  }

                  setState(() {});
                },
                child: DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    radius: Radius.circular(10.r),
                    color: AppColors.primary.withValues(alpha: 0.5),
                    strokeWidth: 1,
                    dashPattern: [6, 3],
                    borderPadding: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                  ),
                  child: Container(
                    width: double.infinity,
                    height: 112.w,
                    color: Color(0xffFDFBFF),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/icons/upload.svg',
                          width: 24.w,
                          height: 24.w,
                        ),
                        Text(
                          'Upload',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Certificates, Licence, Gov Id, etc',
                          style: TextStyle(
                            color: AppColors.hintText,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 72.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6.w,
                children: List.generate(4, (index) {
                  return Container(
                    width: 24.w,
                    height: 6.w,
                    decoration: BoxDecoration(
                      color: index == 3 ? AppColors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  );
                }),
              ),
              SizedBox(height: 12.h),
              SafeArea(
                top: false,
                child: Obx(() {
                  return PrimaryButton(
                    loading: controller.isLoading.value,
                    text: 'Continue',
                    onTap: () async {
                      controller.requestModel.workDetails?.experience =
                          _experienceController.text;
                      controller.requestModel.workDetails?.category =
                          selectedCategoryId;
                      controller.requestModel.attachments?.addAll(
                        _selectedFile,
                      );
                      await controller.signupCompleted();
                    },
                  );
                }),
              ),
              SizedBox(height: 112.h),
            ],
          ),
        ),
      ),
    );
  }
}
