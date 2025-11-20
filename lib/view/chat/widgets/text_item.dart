import 'package:evola/constants/app_colors.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextItemWidget extends StatefulWidget {
  final String text;
  final DateTime time;
  final bool myText;

  const TextItemWidget({
    super.key,
    required this.text,
    required this.myText,
    required this.time,
  });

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
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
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
              TimeFormatter.formatTimeCreatedAt(widget.time),
              style: TextStyle(
                color: AppColors.hintText,
                fontSize: 12.sp,
              ),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ],
    );
  }
}
