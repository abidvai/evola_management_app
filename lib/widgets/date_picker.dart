import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/utils.dart' as utils;

class CustomDatePicker extends StatefulWidget {
  final String? title;
  final String? hintText;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final Color? iconColor;
  final Color? borderColor;
  final int? initialTimeStamp;

  const CustomDatePicker({
    super.key,
    this.title,
    this.hintText,
    this.height,
    this.padding,
    this.iconColor,
    this.borderColor,
    this.initialTimeStamp,
  });

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  late int? selectedTimeStamp = widget.initialTimeStamp;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Text(
              widget.title!,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        GestureDetector(
          onTap: () async {
            final pickedDate = await showDatePicker(
              context: context,
              firstDate: DateTime(1975),
              lastDate: DateTime(2050),
            );

            if (pickedDate != null) {
              setState(() {
                selectedTimeStamp = pickedDate.millisecondsSinceEpoch;
              });
            }
          },
          child: Container(
            width: double.infinity,
            padding: widget.padding ?? EdgeInsets.symmetric(horizontal: 16.w),
            height: widget.height ?? 48.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: widget.borderColor ?? AppColors.border),
            ),
            child: Row(
              children: [
                Text(
                  selectedTimeStamp == null
                      ? widget.hintText ?? 'Select Date'
                      : utils.prettyDate(selectedTimeStamp!),
                  style: TextStyle(
                    color: selectedTimeStamp == null
                        ? AppColors.hintText
                        : AppColors.text,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Spacer(),
                SvgPicture.asset(
                  'assets/icons/calendar.svg',
                  width: 24.w,
                  height: 24.w,
                  color: widget.iconColor ?? AppColors.text,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
