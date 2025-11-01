import 'package:evola/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../model/home/service_deails_model.dart';

class ReviewWidget extends StatefulWidget {
  final BoxBorder? border;
  final EdgeInsetsGeometry? padding;
  final Review review;

  const ReviewWidget({
    super.key,
    this.border = const Border(right: BorderSide(color: AppColors.border)),
    this.padding, required this.review,
  });

  @override
  State<ReviewWidget> createState() => _ReviewWidgetState();
}

class _ReviewWidgetState extends State<ReviewWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 312.w,
      decoration: BoxDecoration(border: widget.border),
      padding: widget.padding ?? EdgeInsets.symmetric(horizontal: 18.w),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Image.network(
                  widget.review.user?.photo ?? '',
                  width: 40.w,
                  height: 40.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) {
                    return Icon(Icons.broken_image_outlined);
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.review.user?.fullName ?? 'unknown',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  //TODO: reviews show if get from api
                  Row(
                    children: [
                      ...List.generate(5, (index) {
                        return Icon(
                          Icons.star_rate_rounded,
                          size: 16.w,
                          color: index == 4
                              ? AppColors.hintText
                              : AppColors.text,
                        );
                      }),
                      SizedBox(width: 6.w),
                    ],
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            widget.review.text ?? '',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
