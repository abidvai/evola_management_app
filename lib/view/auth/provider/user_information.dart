import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/provider/provider_signup_controller.dart';

class UserInformationScreen extends StatefulWidget {
  const UserInformationScreen({super.key});

  @override
  State<UserInformationScreen> createState() => _UserInformationScreenState();
}

class _UserInformationScreenState extends State<UserInformationScreen> {
  final ProviderSignupController controller = Get.find<ProviderSignupController>();


  TextEditingController _occupationController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _occupationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,

      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          color: AppColors.surface,
          child: Column(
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
                    GestureDetector(
                      onTap: () {
                        myRoutes.push(CustomRouts.workDetails);
                      },
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 36.h),
              Text(
                'Upload Information',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 36.h),
              InputFieldVOne(
                title: 'Occupation',
                hintText: 'eg. Wedding management',
                controller: _occupationController,
              ),
              SizedBox(height: 18.h),
              InputFieldVOne(
                title: 'Description',
                hintText: 'eg. Danials wedding world is...',
                controller: _descriptionController,
                maxLines: 5,
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6.w,
                children: List.generate(4, (index) {
                  return Container(
                    width: 24.w,
                    height: 6.w,
                    decoration: BoxDecoration(
                      color: index == 2 ? AppColors.primary : AppColors.border,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  );
                }),
              ),
              SizedBox(height: 12.h),
              SafeArea(
                top: false,
                child: PrimaryButton(
                  text: 'Continue',
                  onTap: () {
                    controller.requestModel.information?.name = _occupationController.text;
                    controller.requestModel.information?.description = _descriptionController.text;
                    myRoutes.push(CustomRouts.workDetails);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
