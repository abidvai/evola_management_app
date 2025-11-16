import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/customer/favorite/favorite.dart';
import 'package:evola/view/customer/home/customer_home_screen.dart';
import 'package:evola/view/customer/notification/notification_screen.dart';
import 'package:evola/view/customer/order/order_screen.dart';
import 'package:evola/view/customer/profile/customer_profile_setting.dart';
import 'package:evola/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class CustomerHomeNavigator extends StatefulWidget {
  final int selectedPage;
  const CustomerHomeNavigator({super.key, required this.selectedPage});

  @override
  State<CustomerHomeNavigator> createState() => _CustomerHomeNavigatorState();
}

class _CustomerHomeNavigatorState extends State<CustomerHomeNavigator> {
  late int _selectedTab = widget.selectedPage;
  late PageController _pageController = PageController(
    initialPage: _selectedTab,
  );

  List<Widget> _pages = [
    CustomerHomeScreen(),
    CustomerNotificationScreen(),
    FavoriteScreen(),
    OrderScreen(),
    CustomerProfileSetting(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: PageView(
                  controller: _pageController,
                  pageSnapping: true,
                  onPageChanged: (value) async {
                    setState(() {
                      _selectedTab = value;
                    });
                  },
                  children: _pages,
                ),
              ),
            ),
            CustomBottomNav(
              navType: NavType.Customer,
              selectedTab: _selectedTab,
              onTabChange: (index) async {
                _pageController.animateToPage(
                  index,
                  duration: Duration(milliseconds: 372),
                  curve: Curves.easeInOut,
                );

                setState(() {
                  _selectedTab = index;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
