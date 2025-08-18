import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/customer/favorite/widgets/favorite_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<ServiceModel> _favorites = [
    ServiceModel(
      favorite: true,
      image: 'assets/images/temp/service_9.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_10.png',
      price: 150,
      rating: 4.5,
      title: 'Photography services',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_11.png',
      price: 200,
      rating: 4.5,
      title: 'Grooming expert',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_12.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      color: AppColors.surface,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              bottom: false,
              child: Text(
                'Saved',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Wrap(
              spacing: 18.w,
              runSpacing: 18.w,
              children: _favorites.map((item) {
                return FavoriteItem(model: item);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
