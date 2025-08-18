import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/customer/search/search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchPlaceholder extends StatelessWidget {
  const SearchPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final child = Container(
      width: double.infinity,
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff3A0067).withValues(alpha: 0.12),
            blurRadius: 12.h,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset('assets/images/search.png', width: 28.w),
          SizedBox(width: 12.w),
          Text(
            'Search ...',
            style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
          ),
        ],
      ),
    );

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return SearchScreen();
            },
          ),
        );
      },
      child: Material(
        color: Colors.transparent,
        textStyle: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
        child: Hero(
          tag: 'home_search_bar',
          placeholderBuilder: (context, heroSize, child) => child,
          child: child,
        ),
      ),
    );
  }
}
