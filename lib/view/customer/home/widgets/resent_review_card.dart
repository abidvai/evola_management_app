import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/service/service_details.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ResentReviewCard extends StatefulWidget {
  final ServiceModel model;

  const ResentReviewCard({super.key, required this.model});

  @override
  State<ResentReviewCard> createState() => _ResentReviewCardState();
}

class _ResentReviewCardState extends State<ResentReviewCard> {
  late bool _favorite = widget.model.favorite;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return ServiceDetails(model: widget.model);
            },
          ),
        );
      },
      child: Container(
        width: 104.w,
        margin: EdgeInsets.only(right: 16.w),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Material(
                  color: Colors.transparent,
                  child: Hero(
                    tag: widget.model.image,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: Image.asset(
                        widget.model.image,
                        width: 104.w,
                        height: 86.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.h, right: 4.w),
                  child: HeartBeatAnimation(
                    selected: _favorite,
                    selectedChild: SvgPicture.asset(
                      'assets/icons/heart_fill.svg',
                      width: 20.w,
                    ),
                    unselectedChild: SvgPicture.asset(
                      'assets/icons/heart.svg',
                      width: 20.w,
                    ),
                    duration: Duration(milliseconds: 212),
                    scale: 1.3,
                    onChange: () {
                      setState(() {
                        _favorite = !_favorite;
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              widget.model.title,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            SizedBox(height: 4.h),
            Row(
              children: [
                Text(
                  '\$${widget.model.price.toString()}/',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 13.sp,
                  ),
                ),
                Text(
                  'hrs',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 11.sp,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(bottom: 2.h),
                  child: Icon(
                    Icons.star_rate_rounded,
                    size: 16,
                    color: AppColors.deselected,
                  ),
                ),
                Text(
                  '${widget.model.rating}',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
