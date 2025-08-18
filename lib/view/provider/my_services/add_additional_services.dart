import 'dart:io';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/utils.dart' as utils;

class AddAdditionalServices extends StatefulWidget {
  const AddAdditionalServices({super.key});

  @override
  State<AddAdditionalServices> createState() => _AddAdditionalServicesState();
}

class _AddAdditionalServicesState extends State<AddAdditionalServices> {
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
          'Additional Services',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacer(flex: 2),
      ],
    ),
  );

  TextEditingController _titleController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();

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

  File? _selectedImage = null;
  Uint8List? _selectedImageData = null;

  Widget _imageWidget() {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.memory(
            _selectedImageData!,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedImage = null;
              _selectedImageData = null;
            });
          },
          child: Container(
            width: 20.w,
            height: 20.w,
            margin: EdgeInsets.only(top: 6.w, right: 6.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
            ),
            child: Center(
              child: Icon(
                Icons.close_rounded,
                size: 16.w,
                color: AppColors.text,
              ),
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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        color: AppColors.surface,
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
            InputFieldVOne(
              title: 'Description',
              hintText: 'Your description goes here...',
              controller: _descriptionController,
              minLines: 4,
              maxLines: 4,
            ),
            SizedBox(height: 24.h),
            Text(
              'Upload Image',
              style: TextStyle(
                color: Color(0xff4A4A4A),
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 6.h),
            GestureDetector(
              onTap: () async {
                final image = await utils.pickImageFromGallery(
                  context: context,
                  limit: 1,
                );

                if (image == null) return;

                final imageData = await image[0].readAsBytes();

                setState(() {
                  _selectedImageData = imageData;
                  _selectedImage = image[0];
                });
              },
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  radius: Radius.circular(10.r),
                  color: AppColors.primary.withValues(alpha: 0.5),
                  strokeWidth: 1,
                  dashPattern: [6, 3], // [dash length, gap length]
                  borderPadding: EdgeInsets.zero,
                  padding: EdgeInsets.zero,
                ),
                child: Container(
                  width: (1.sw - 40.w - 36.w) / 3,
                  height: (1.sw - 40.w - 36.w) / 3,
                  child: _selectedImageData == null
                      ? Center(
                          child: SvgPicture.asset(
                            'assets/icons/image_pick.svg',
                            width: 28.w,
                            height: 28.w,
                          ),
                        )
                      : _imageWidget(),
                ),
              ),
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
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Confirm',
                onTap: () {
                  myRoutes.pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
