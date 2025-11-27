import 'package:evola/constants/app_colors.dart';
import 'package:evola/common_widget/Service_showing_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../home/controller/search_controller.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final searchController = Get.put(SearchControllerEx());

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
                  searchController.searchFunc(value);
                } else {
                  searchController.searchServicesList.clear();
                }
              },
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  searchController.recentSearch.add(value);
                  searchController.saveRecentSearches(
                    searchController.recentSearch.toList(),
                  );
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
            SizedBox(height: 10.h),
            SafeArea(
              bottom: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  SizedBox(width: 40.w),
                  Text(
                    'Search here!',
                    style: TextStyle(
                      color: AppColors.primary,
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
                        color: AppColors.primary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    ...searchController.recentSearch.map((e) {
                      return GestureDetector(
                        onTap: () async {
                          if (e.isNotEmpty) {
                            searchController.searchController.text = e;
                            searchController.searchText.value = e;
                            await searchController.searchFunc(e);
                          }
                        },
                        child: Row(
                          children: [
                            Text(e.toString()),
                            Spacer(),
                            IconButton(
                              onPressed: () {
                                searchController.recentSearch.remove(e);
                              },
                              icon: Icon(
                                Icons.cancel_outlined,
                                size: 22.w,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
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
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.8,
                    mainAxisSpacing: 2.h,
                    crossAxisSpacing: 5.w,
                  ),
                  itemCount: searchController.searchServicesList.length,
                  itemBuilder: (context, index) {
                    final service = searchController.searchServicesList[index];
                    return ServiceShowingCard(model: service);
                  },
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

// ListView.separated(
//                   padding: EdgeInsets.zero,
//                   scrollDirection: Axis.vertical,
//                   itemBuilder: (context, index) {
//                     final service = searchController.searchServicesList[index];
//                     return ServiceShowingCard(model: service);
//                   },
//                   separatorBuilder: (context, index) {
//                     return SizedBox(height: 20.h);
//                   },
//                   itemCount: searchController.searchServicesList.length,
//                 ),
