import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CongratulationScreen extends StatefulWidget {
  const CongratulationScreen({super.key});

  @override
  State<CongratulationScreen> createState() => _CongratulationScreenState();
}

class _CongratulationScreenState extends State<CongratulationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20.w),
        color: AppColors.surface,
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Text(
                'Congratulations!',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              'Your account is complete',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            Image.asset(
              'assets/images/congratulations.png',
              width: 0.5.sw,
              fit: BoxFit.fitWidth,
            ),
            Spacer(),
            SafeArea(
              top: false,
              child: PrimaryButton(
                text: 'Get Started',
                tailing: Icon(
                  Icons.arrow_forward,
                  color: AppColors.white,
                  size: 24.w,
                ),
                onTap: () {
                  myRoutes.go(CustomRouts.providerHome);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
