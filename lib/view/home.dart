import 'package:evola/constants/app_colors.dart';
import 'package:evola/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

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
            CustomBottomNav(
              selectedTab: _selectedTab,
              onTabChange: (index) {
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
