import 'package:evola/constants/app_colors.dart';
import 'package:evola/common_widget/Service_showing_card.dart';
import 'package:evola/view/customer/home/controller/homeTabController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PopularServiceAll extends StatelessWidget {
  final String type;

  PopularServiceAll({super.key, required this.type});

  final HomeTabController homeController = Get.find<HomeTabController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: Text(
          type == 'Service'
              ? 'Popular Services'
              : type == 'Event'
              ? 'Popular Event'
              : '',
          style: TextStyle(color: AppColors.text),
        ),
        backgroundColor: AppColors.primary,
      ),
      body: Obx(() {
        if (homeController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (homeController.serviceList.isEmpty) {
          return Expanded(
            child: SizedBox(height: 1.sh, child: Text('No service found')),
          );
        } else {
          return Expanded(
            child: GridView.builder(
              padding: EdgeInsets.fromLTRB(10, 16, 4, 6),
              scrollDirection: Axis.vertical,
              itemCount: type == 'Service'
                  ? homeController.onlyService.length
                  : type == 'Event'
                  ? homeController.eventService.length
                  : null,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5.h,
                mainAxisExtent: 200.h,
                crossAxisSpacing: 2.w,
              ),
              itemBuilder: (context, index) {
                final service = type == 'Service'
                    ? homeController.onlyService[index]
                    : homeController.eventService[index];
                return ServiceShowingCard(model: service);
              },
            ),
          );
        }
      }),
    );
  }
}
