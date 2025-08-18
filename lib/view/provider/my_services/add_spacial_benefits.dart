import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddSpacialBenefits extends StatefulWidget {
  const AddSpacialBenefits({super.key});

  @override
  State<AddSpacialBenefits> createState() => _AddSpacialBenefitsState();
}

class _AddSpacialBenefitsState extends State<AddSpacialBenefits> {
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
          'Spacial Benefits',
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
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Next',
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
