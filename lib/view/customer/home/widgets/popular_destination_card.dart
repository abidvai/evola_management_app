import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/service/service_details.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PopularDestinationCard extends StatefulWidget {
  final ServiceModel model;

  const PopularDestinationCard({super.key, required this.model});

  @override
  State<PopularDestinationCard> createState() => _PopularDestinationCardState();
}

class _PopularDestinationCardState extends State<PopularDestinationCard> {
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
        width: 164.w,
        margin: EdgeInsets.only(right: 16.w),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Hero(
                  tag: widget.model.image,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.asset(
                      widget.model.image,
                      width: 164.w,
                      height: 136.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8.h, right: 8.w),
                  child: HeartBeatAnimation(
                    selected: _favorite,
                    selectedChild: SvgPicture.asset(
                      'assets/icons/heart_fill.svg',
                      width: 24.w,
                    ),
                    unselectedChild: SvgPicture.asset(
                      'assets/icons/heart.svg',
                      width: 24.w,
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
            SizedBox(height: 8.h),
            Container(
              height: 46.h,
              width: double.infinity,
              child: Text(
                widget.model.title,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  '\$${widget.model.price.toString()}/',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 15.sp,
                  ),
                ),
                Text(
                  'hrs',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 12.sp,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(bottom: 2.h, right: 4.w),
                  child: Icon(
                    Icons.star_rate_rounded,
                    size: 20,
                    color: Colors.yellow[600],
                  ),
                ),
                Text(
                  '${widget.model.rating}',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 15.sp,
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
