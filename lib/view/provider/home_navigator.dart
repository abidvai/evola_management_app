import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/provider/home/home_screen.dart';
import 'package:evola/view/provider/message/message_screen.dart';
import 'package:evola/view/provider/notification/notification_screen.dart';
import 'package:evola/view/provider/order/provider_order_screen.dart';
import 'package:evola/view/provider/profile/profile_setting.dart';
import 'package:evola/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class ProviderHomeNavigator extends StatefulWidget {
  final int selectedPage;
  const ProviderHomeNavigator({super.key, required this.selectedPage});

  @override
  State<ProviderHomeNavigator> createState() => _ProviderHomeNavigatorState();
}

class _ProviderHomeNavigatorState extends State<ProviderHomeNavigator> {
  late int _selectedTab = widget.selectedPage;
  late PageController _pageController = PageController(
    initialPage: _selectedTab,
  );

  List<Widget> _pages = [
    ProviderHomeScreen(),
    ProviderMessageScreen(),
    ProviderNotificationScreen(),
    ProviderOrderScreen(),
    ProviderProfileSetting(),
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
              navType: NavType.Provider,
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
