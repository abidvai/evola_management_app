import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/common_widget/Service_showing_card.dart';
import 'package:evola/view/customer/search/widgets/search_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../home/controller/search_controller.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final searchController = Get.put(SearchControllerEx());

  // Widget _suggestionWidget({
  //   required String image,
  //   required String title,
  //   required String subTitle,
  // }) {
  //   return Padding(
  //     padding: EdgeInsets.only(top: 20.h),
  //     child: Row(
  //       children: [
  //         Image.asset(image, width: 28.w, height: 28.w),
  //         SizedBox(width: 12.w),
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 title,
  //                 style: TextStyle(
  //                   fontSize: 16.sp,
  //                   color: AppColors.text,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //                 overflow: TextOverflow.ellipsis,
  //                 maxLines: 1,
  //               ),
  //               Text(
  //                 subTitle,
  //                 style: TextStyle(fontSize: 14.sp, color: AppColors.hintText),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _searchWidget() {
    return Container(
      width: double.infinity,
      height: 50.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xff3A0067).withValues(alpha: 0.12),
            blurRadius: 12.h,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Image.asset('assets/images/search.png', width: 28.w),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: searchController.searchController,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: 'Search ...',
                hintStyle: TextStyle(
                  color: AppColors.hintText,
                  fontSize: 14.sp,
                ),
              ),
              onChanged: (value) {
                searchController.searchText.value = value;
                if (value.isNotEmpty) {
                  searchController.searchFunc();
                } else {
                  searchController.searchServicesList.clear();
                }
              },
            ),
          ),
          Container(
            width: 25.w,
            height: 20.w,
            decoration: BoxDecoration(
              color: AppColors.border,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  searchController.searchController.clear();
                  searchController.searchText.value = '';
                  searchController.searchServicesList.clear();
                },
                icon: Icon(
                  Icons.close_rounded,
                  color: AppColors.white,
                  size: 16.w,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.surface,
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              bottom: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Search here!',
                    style: TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.w600,
                      fontSize: 24.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.w),
            _searchWidget(),
            SizedBox(height: 16.h),

            /// Search functionality
            Obx(() {
              if (searchController.searchText.value.isEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Searches',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                );
              }

              if (searchController.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }
              if (searchController.searchServicesList.isEmpty) {
                return Center(child: Text('No Search result found'));
              }
              return Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    final service =
                        searchController.searchServicesList[index];
                    return ServiceShowingCard(model: service);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 10.h);
                  },
                  itemCount: searchController.searchServicesList.length,
                ),
              );
            }),
            SizedBox(height: 72.h),
          ],
        ),
      ),
    );
  }
}
