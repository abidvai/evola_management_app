import 'package:evola/constants/app_colors.dart';
import 'package:evola/testing/service_card_ex.dart';
import 'package:evola/view/customer/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PopularServiceAll extends StatelessWidget {
  PopularServiceAll({super.key});

  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: Text('Popular Services'),
      backgroundColor: AppColors.surface,),
      body: Obx(() {
        if (homeController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else if (homeController.serviceList.isEmpty) {
          return Expanded(
            child: SizedBox(
              height: 1.sh,
              child: Text('No service found'),
            ),
          );
        } else {
          return Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 5.h),
              scrollDirection: Axis.vertical,
              itemCount: homeController.serviceList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10.h,
                mainAxisExtent: 210.h,
                crossAxisSpacing: 2.w,
              ),
              itemBuilder: (context, index) {
                final service = homeController.serviceList[index];
                return PopularDestinationCardTest(model: service);
              },
            ),
          );
        }
      }),
    );
  }
}
