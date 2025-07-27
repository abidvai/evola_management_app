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
    final localStorage = await SharedPreferences.getInstance();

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
      backgroundColor: AppColors.primary,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            Image.asset(
              'assets/images/splash_bg.jpg',
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/icons/logo.svg',
                    width: 75.w,
                    height: 75.w,
                    color: AppColors.surface,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'evola',
                    style: TextStyle(
                      color: AppColors.surface,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
