import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/service/service_details.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SearchItem extends StatefulWidget {
  final ServiceModel model;

  const SearchItem({super.key, required this.model});

  @override
  State<SearchItem> createState() => _SearchItemState();
}

class _SearchItemState extends State<SearchItem> {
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
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 28.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      width: double.infinity,
                      height: 178.w,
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
            Text(
              widget.model.title,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            SizedBox(height: 4.h),
            Text(
              'Photography',
              style: TextStyle(
                color: AppColors.hintText,
                fontSize: 14.sp,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  '\$${widget.model.price.toString()}/',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 16.sp,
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
                    fontSize: 16.sp,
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
