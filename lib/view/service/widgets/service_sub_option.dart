import 'package:evola/constants/app_colors.dart';
import 'package:evola/constants/credential.dart';
import 'package:evola/model/personalizarion/payment_history_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServiceSubOption extends StatefulWidget {
  final Additionals additional;
  const ServiceSubOption({super.key, required this.additional});

  @override
  State<ServiceSubOption> createState() => _ServiceSubOptionState();
}

class _ServiceSubOptionState extends State<ServiceSubOption> {
  bool _selected = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      margin: EdgeInsets.only(bottom: 18.h),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _selected = !_selected;
              });
            },
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: _selected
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
              child: _selected
                  ? Center(
                      child: Icon(
                        Icons.done_rounded,
                        size: 14,
                        color: AppColors.surface,
                      ),
                    )
                  : null,
            ),
          ),

          SizedBox(width: 12.w),
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.network(
              '${widget.additional.image}' ?? '',
              width: 72.w,
              height: 64.w,
              fit: BoxFit.cover,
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
                    widget.additional.title ?? '',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    widget.additional.price.toString(),
                    style: TextStyle(
                      color: AppColors.hintText,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    widget.additional.description ?? '',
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
