import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/constants/app_colors.dart';

class CustomBottomNav extends StatefulWidget {
  final int selectedTab;
  final void Function(int index)? onTabChange;
  const CustomBottomNav({
    super.key,
    required this.selectedTab,
    this.onTabChange,
  });

  @override
  State<CustomBottomNav> createState() => CustomBottomNavState();
}

class CustomBottomNavState extends State<CustomBottomNav> {
  late int _selectedTab = widget.selectedTab;

  final List<String> _tabs = ['Home', 'Order', 'Wishlist', 'Cart', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 12.h),
      decoration: BoxDecoration(color: Color(0xff000A08)),
      child: SafeArea(
        top: false,
        bottom: true,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _tabs.asMap().entries.map((entry) {
            final item = entry.value;
            final index = entry.key;

            final image =
                'assets/icons/bottom_nav/${item.toLowerCase()}${widget.selectedTab == item ? '_fill' : ''}.svg';
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = index;
                });
                widget.onTabChange?.call(index);
              },
              child: Container(
                color: Colors.transparent,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      image,
                      width: 24.w,
                      height: 24.w,
                      color: widget.selectedTab == index
                          ? AppColors.secondary
                          : AppColors.white,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      item,
                      style: TextStyle(
                        color: widget.selectedTab == index
                            ? AppColors.secondary
                            : AppColors.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
