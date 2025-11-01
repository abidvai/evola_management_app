import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/model/service_model.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/service/service_details.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class FavoriteItem extends StatefulWidget {
  final ModelService model;

  const FavoriteItem({super.key, required this.model});

  @override
  State<FavoriteItem> createState() => _FavoriteItemState();
}

class _FavoriteItemState extends State<FavoriteItem> {

  final FavouriteController favouriteController = Get.find<FavouriteController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.of(context).push(
        //   MaterialPageRoute(
        //     builder: (context) {
        //       return ServiceDetails(model: widget.model);
        //     },
        //   ),
        // );
      },
      child: Container(
        width: (1.sw - 32.w - 18.w) / 2,
        child: Column(
          children: [
            Flexible(
              flex: 2,
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  Hero(
                    tag: widget.model.id.toString(),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: Image.network(
                        widget.model.service?.coverPhoto ?? '',
                        width: (1.sw - 32.w - 18.w) / 2,
                        height: 136.w,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: (1.sw - 32.w - 18.w) / 2,
                            height: 136.w,
                            color: Colors.grey[300],
                            child: Icon(Icons.image_not_supported, color: Colors.grey),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 8.h, right: 8.w),
                    child: IconButton(
                      onPressed: () async {
                        await favouriteController.removeSaved(widget.model.id!);
                      },
                      icon: Icon(Icons.favorite, color: Colors.red,),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.h),
            Container(
              height: 26.h,
              width: double.infinity,
              child: Text(
                widget.model.service?.title ?? '',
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
                  '\$${widget.model.service?.price.toString()}',
                  style: TextStyle(
                    color: AppColors.deselected,
                    fontSize: 15.sp,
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
                  '${widget.model.averageRating.toString()}',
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
