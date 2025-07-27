import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/constants/app_colors.dart';

class CustomIconButton extends StatelessWidget {
  final double? width;
  final double? height;
  final Color? color;
  final BorderRadius? borderRadius;
  final String iconPath;

  const CustomIconButton({
    super.key,
    required this.iconPath,
    this.width,
    this.height,
    this.color,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 52.h,
      height: height ?? 52.h,
      decoration: BoxDecoration(
        color: color ?? AppColors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(100),
      ),
      child: Center(child: SvgPicture.asset(iconPath)),
    );
  }
}
