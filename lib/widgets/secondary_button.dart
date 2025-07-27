import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:evola/constants/app_colors.dart';

class SecondaryButton extends StatefulWidget {
  final bool loading;
  final String text;
  final void Function()? onTap;
  final Color? color;
  final TextStyle? textStyle;
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;

  const SecondaryButton({
    super.key,
    this.loading = false,
    required this.text,
    this.height,
    this.width,
    this.borderRadius,
    this.onTap,
    this.color,
    this.textStyle,
  });

  @override
  State<SecondaryButton> createState() => SecondaryButtonState();
}

class SecondaryButtonState extends State<SecondaryButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.loading) return;
        widget.onTap?.call();
      },
      child: Container(
        width: widget.width ?? double.infinity,
        height: widget.height ?? 56.h,
        decoration: BoxDecoration(
          borderRadius: widget.borderRadius ?? BorderRadius.circular(100.r),
          border: Border.all(color: widget.color ?? AppColors.primary),
        ),
        child: Center(
          child: Text(
            widget.text,
            style:
                widget.textStyle ??
                TextStyle(
                  color: widget.color ?? AppColors.primary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
