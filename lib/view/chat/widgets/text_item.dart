import 'package:evola/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextItemWidget extends StatefulWidget {
  final String text;
  final bool myText;

  const TextItemWidget({super.key, required this.text, required this.myText});

  @override
  State<TextItemWidget> createState() => _TextItemWidgetState();
}

class _TextItemWidgetState extends State<TextItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: widget.myText
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: widget.myText
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 18.w),
              decoration: BoxDecoration(
                color: widget.myText ? AppColors.primary : AppColors.border,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                  bottomLeft: widget.myText
                      ? Radius.circular(20.r)
                      : Radius.circular(2.r),
                  bottomRight: !widget.myText
                      ? Radius.circular(20.r)
                      : Radius.circular(2.r),
                ),
              ),
              constraints: BoxConstraints(maxWidth: .7.sw),
              child: Text(
                widget.text,
                style: TextStyle(
                  color: widget.myText ? AppColors.surface : AppColors.text,
                  fontSize: 14.sp,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              '2:00 AM',
              style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ],
    );
  }
}
