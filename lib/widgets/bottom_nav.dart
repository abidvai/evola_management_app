import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/constants/app_colors.dart';

enum NavType { Customer, Provider }

class CustomBottomNav extends StatefulWidget {
  final int selectedTab;
  final void Function(int index)? onTabChange;
  final NavType navType;

  const CustomBottomNav({
    super.key,
    required this.selectedTab,
    required this.navType,
    this.onTabChange,
  });

  @override
  State<CustomBottomNav> createState() => CustomBottomNavState();
}

class CustomBottomNavState extends State<CustomBottomNav> {
  final List<String> _customerTabs = [
    'Home',
    'Message',
    'Favorite',
    'Order',
    'Profile',
  ];

  final List<String> _providerTabs = [
    'Home',
    'Message',
    'Notification',
    'Bag',
    'Profile',
  ];

  late List<String> _tabs;

  @override
  void initState() {
    super.initState();

    if (widget.navType == NavType.Customer) {
      _tabs = _customerTabs;
    } else {
      _tabs = _providerTabs;
    }
  }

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
                widget.onTabChange?.call(index);
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 272),
                decoration: BoxDecoration(
                  color: widget.selectedTab == index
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
                    crossFadeState: widget.selectedTab == index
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
