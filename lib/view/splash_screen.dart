import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 1500), () {
      _initRedirect();
    });
  }

  void _initRedirect() async {
    // final localStorage = await SharedPreferences.getInstance();
    myRoutes.go(CustomRouts.selectRole);

    // final accessToken = localStorage.getString('access_token');
    // if (accessToken != null) {
    //   myRoutes.go(CustomRouts.home);
    // } else {
    //   myRoutes.go(CustomRouts.onboarding);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/logo.png', width: 56.w),
              SizedBox(height: 20.h),
              Image.asset('assets/images/logo_name.png', width: 136.w),
            ],
          ),
        ),
      ),
    );
  }
}
