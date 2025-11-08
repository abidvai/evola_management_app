import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/date_formatter.dart';
import 'package:evola/view/provider/home/controller/my_service_controller.dart';
import 'package:evola/view/provider/model/provider_service_list_model.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class MyServicesScreen extends StatefulWidget {
  const MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() => _MyServicesScreenState();
}

class _MyServicesScreenState extends State<MyServicesScreen> {
  final MyServiceController myServiceController = Get.put(
    MyServiceController(),
  );
  final _header = SafeArea(
    bottom: false,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              myRoutes.pop();
            },
            child: Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.border,
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: 16.w,
                  color: AppColors.text,
                ),
              ),
            ),
          ),
          Spacer(flex: 1),
          Text(
            'My Services',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    ),
  );

  Widget _optionSelectorWidget() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(() {
          return Row(
            spacing: 12.w,
            children: myServiceController.options.map((item) {
              return GestureDetector(
                onTap: () {
                  print(item);
                  myServiceController.selectedOption.value = item;
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 272),
                  padding: EdgeInsets.symmetric(
                    vertical: 8.w,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    color: myServiceController.selectedOption.value == item
                        ? AppColors.primary
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      color: myServiceController.selectedOption.value == item
                          ? AppColors.surface
                          : AppColors.text,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        }),
      ),
    );
  }

  // Widget _serviceWidget(MyServiceModel model, int index) {
  //   return GestureDetector(
  //     onTap: () {
  //       if (_selectedIndex == index) {
  //         setState(() {
  //           _selectedIndex = -1;
  //         });
  //       } else {
  //         setState(() {
  //           _selectedIndex = index;
  //         });
  //       }
  //     },
  //     child: Container(
  //       width: double.infinity,
  //       padding: EdgeInsets.all(12.w),
  //       margin: EdgeInsets.only(bottom: 18.h, left: 20.w, right: 20.w),
  //       decoration: BoxDecoration(
  //         color: AppColors.surface,
  //         borderRadius: BorderRadius.circular(12.r),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Color(0xff242424).withValues(alpha: 0.1),
  //             blurRadius: 20.w,
  //           ),
  //         ],
  //       ),
  //       child: Column(
  //         children: [
  //           Row(
  //             children: [
  //               ClipRRect(
  //                 borderRadius: BorderRadius.circular(10.r),
  //                 child: Image.asset(
  //                   model.image,
  //                   width: 96.w,
  //                   height: 72.w,
  //                   fit: BoxFit.cover,
  //                 ),
  //               ),
  //               SizedBox(width: 12.w),
  //               Expanded(
  //                 child: Container(
  //                   width: double.infinity,
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Text(
  //                         model.name,
  //                         style: TextStyle(
  //                           color: AppColors.text,
  //                           fontSize: 14.sp,
  //                           fontWeight: FontWeight.w500,
  //                         ),
  //                         maxLines: 2,
  //                         overflow: TextOverflow.ellipsis,
  //                       ),
  //                       SizedBox(height: 12.h),
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                         children: [
  //                           Text(
  //                             '\$${model.price}',
  //                             style: TextStyle(
  //                               color: AppColors.text,
  //                               fontSize: 16.sp,
  //                               fontWeight: FontWeight.w600,
  //                             ),
  //                           ),
  //                           Text(
  //                             'Since 10 Mar 25',
  //                             style: TextStyle(
  //                               color: AppColors.hintText,
  //                               fontSize: 13.sp,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //           // if (_selectedIndex == index)
  //             Container(
  //               margin: EdgeInsets.only(top: 18.h),
  //               child: Row(
  //                 children: [
  //                   Expanded(
  //                     child: PrimaryButton(
  //                       text: 'Delete',
  //                       height: 36.h,
  //                       borderRadius: BorderRadius.circular(10.r),
  //                       backgroundColor: Color(0xffFFE6E6),
  //                       textStyle: TextStyle(
  //                         color: Color(0xff580303),
  //                         fontSize: 14.sp,
  //                       ),
  //                     ),
  //                   ),
  //                   SizedBox(width: 12.w),
  //                   Expanded(
  //                     child: PrimaryButton(
  //                       text: 'Edit',
  //                       height: 36.h,
  //                       borderRadius: BorderRadius.circular(10.r),
  //                       backgroundColor: Color(0xffF9F4FF),
  //                       textStyle: TextStyle(
  //                         color: Color(0xff3C0E77),
  //                         fontSize: 14.sp,
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _header,
                      SizedBox(height: 18.h),
                      _optionSelectorWidget(),
                      SizedBox(height: 25.h),
                      Obx(() {
                        if (myServiceController.isLoading.value) {
                          return Center(child: CircularProgressIndicator());
                        }
                        final filteredService =
                            myServiceController.filteredServiceList;

                        if (filteredService.isEmpty) {
                          return SizedBox(
                            height: 1.sh - 300.h,
                            child: Center(
                              child: Text(
                                'No ${myServiceController.selectedOption.value} service found',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ),
                          );
                        }
                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          // physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: filteredService.length,
                          separatorBuilder: (_, __) => SizedBox(height: 10.h),
                          itemBuilder: (context, index) {
                            final service = filteredService[index];
                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: savedServiceContainer(service),
                            );
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: GestureDetector(
                onTap: () {
                  myRoutes.push(CustomRouts.createService);
                },
                child: Container(
                  width: double.infinity,
                  height: 56.h,
                  margin: EdgeInsets.only(top: 20.w, left: 20.w, right: 20.w),
                  decoration: BoxDecoration(
                    color: Color(0xffF9F4FF),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, size: 24.w, color: Color(0xff3C0E77)),
                        SizedBox(width: 8.w),
                        Text(
                          'Create New Services',
                          style: TextStyle(
                            color: Color(0xff3C0E77),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget savedServiceContainer(ProviderServiceList service) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: FadeInImage.assetNetwork(
                fit: BoxFit.cover,
                width: 105.w,
                height: 76.h,
                placeholder: 'assets/images/logo.png',
                image: service.coverPhoto ?? '',
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Container(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.category?.title ?? '',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${service.price}',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          DateFormatter.formatDate(service.createdAt),
                          style: TextStyle(
                            color: AppColors.hintText,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
