import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Service_showing_card.dart';

class SeeAllScreen extends StatelessWidget {
  final String title;
  final List<ServicesModel> serviceList;

  const SeeAllScreen({super.key, required this.title, required this.serviceList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text(title),
      ),
      body: Expanded(child: GridView.builder(
        padding: EdgeInsets.fromLTRB(10, 6, 4, 6),
        scrollDirection: Axis.vertical,
        itemCount: serviceList.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 5.h,
          mainAxisExtent: 210.h,
          crossAxisSpacing: 2.w,
        ),
        itemBuilder: (context, index) {
          final service = serviceList[index];
          return ServiceShowingCard(model: service);
        },
      )),
    );
  }
}
