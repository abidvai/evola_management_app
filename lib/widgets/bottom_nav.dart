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

  final List<String> _tabs = [
    'Home',
    'Notification',
    'Favorite',
    'Order',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 12.h, bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        bottom: true,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _tabs.asMap().entries.map((entry) {
            final item = entry.value;
            final index = entry.key;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = index;
                });
                widget.onTabChange?.call(index);
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 272),
                decoration: BoxDecoration(
                  color: _selectedTab == index
                      ? Color(0xffEFEEF9)
                      : AppColors.surface,
                  shape: BoxShape.circle,
                ),
                width: 40.w,
                height: 40.w,
                child: Center(
                  child: AnimatedCrossFade(
                    firstChild: SvgPicture.asset(
                      'assets/icons/bottom_nav/${item.toLowerCase()}.svg',
                      width: 20.w,
                      height: 20.w,
                    ),
                    secondChild: SvgPicture.asset(
                      'assets/icons/bottom_nav/${item.toLowerCase()}_fill.svg',
                      width: 20.w,
                      height: 20.w,
                    ),
                    crossFadeState: _selectedTab == index
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: Duration(milliseconds: 272),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
