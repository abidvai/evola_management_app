import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/personalizarion/payment_history_model.dart';
import 'package:evola/view/service/controller/service_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class ServiceSubOption extends StatelessWidget {
  final Additionals additional;
  final int index;
  final ServiceDetailsController serviceDetailsController;

  const ServiceSubOption({
    super.key,
    required this.additional,
    required this.serviceDetailsController,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      margin: EdgeInsets.only(bottom: 18.h),
      child: Row(
        children: [
          Obx(() {
            final isSelected = serviceDetailsController.isSelected(additional.id!);

            return GestureDetector(
              onTap: () {
                serviceDetailsController.toggleSelection(additional.id!);
              },
              child: Container(
                width: 20.w,
                height: 20.w,
                decoration: isSelected
                    ? BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xff9000FF), Color(0xffDCAFFF)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  shape: BoxShape.circle,
                )
                    : BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(width: 2, color: AppColors.border),
                ),
                child: isSelected
                    ? Center(
                  child: Icon(
                    Icons.done_rounded,
                    size: 14,
                    color: AppColors.surface,
                  ),
                )
                    : null,
              ),
            );
          }),

          SizedBox(width: 12.w),
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: FadeInImage.assetNetwork(
              placeholder: 'assets/images/logo.png',
              image: '${additional.image}',
              width: 72.w,
              height: 64.h,
              fit: BoxFit.cover,
              imageErrorBuilder: (context, error, stackTrace) {
                return Image.asset('assets/images/logo.png', width: 72.w, height: 64.h, fit: BoxFit.cover,);
              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    additional.title ?? '',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    additional.price.toString(),
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    additional.description ?? '',
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
