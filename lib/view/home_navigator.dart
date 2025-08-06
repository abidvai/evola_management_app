import 'dart:async';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/view/home/home_screen.dart';
import 'package:evola/view/profile/profile_screen.dart';
import 'package:evola/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class HomeNavigator extends StatefulWidget {
  final int selectedPage;
  const HomeNavigator({super.key, required this.selectedPage});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  late int _selectedTab = widget.selectedPage;
  late PageController _pageController = PageController(
    initialPage: _selectedTab,
  );

  List<Widget> _pages = [
    HomeScreen(),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.green,
      child: Center(child: Text('Notification')),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.amber,
      child: Center(child: Text('Favorite')),
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.pink,
      child: Center(child: Text('Order')),
    ),
    ProfileScreen(),
  ];

  Timer? _navDelayTimer;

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
