import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/customer/search/widgets/search_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Widget _recentItemWidget() {
    return Padding(
      padding: EdgeInsets.only(top: 20.h),
      child: Row(
        children: [
          Image.asset('assets/images/clock.png', width: 28.w, height: 28.w),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ul. Działkowa 67, Szczecin 71-755',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Text(
                  'Jun 20,2025',
                  style: TextStyle(fontSize: 14.sp, color: AppColors.hintText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _suggestionWidget({
    required String image,
    required String title,
    required String subTitle,
  }) {
    return Padding(
      padding: EdgeInsets.only(top: 20.h),
      child: Row(
        children: [
          Image.asset(image, width: 28.w, height: 28.w),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Text(
                  subTitle,
                  style: TextStyle(fontSize: 14.sp, color: AppColors.hintText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  TextEditingController _searchController = TextEditingController();

  String _searchText = '';

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text;
      });
    });
  }

  Widget _searchWidget() {
    return Material(
      color: Colors.transparent,
      textStyle: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
      child: Hero(
        tag: 'home_search_bar',
        child: Container(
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
                  controller: _searchController,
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
                ),
              ),
              Container(
                width: 20.w,
                height: 20.w,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.close_rounded,
                    color: AppColors.white,
                    size: 16.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<ServiceModel> _searchResults = [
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
    return Scaffold(
      body: Container(
        color: AppColors.surface,
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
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
              SizedBox(height: 36.h),
              if (_searchText.isEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Searches',
                      style: TextStyle(color: AppColors.text, fontSize: 14.sp),
                    ),
                    _recentItemWidget(),
                    _recentItemWidget(),
                    _recentItemWidget(),
                    SizedBox(height: 24.h),
                    Text(
                      'Suggested Events',
                      style: TextStyle(color: AppColors.text, fontSize: 14.sp),
                    ),
                    _suggestionWidget(
                      image: 'assets/images/hall.png',
                      title: 'Best Halls',
                      subTitle: 'Find the nearest event places',
                    ),
                    _suggestionWidget(
                      image: 'assets/images/hall.png',
                      title: 'Toranto, Canada',
                      subTitle: 'Best of your location',
                    ),
                    _suggestionWidget(
                      image: 'assets/images/celebrate.png',
                      title: 'Best Event',
                      subTitle: 'Best of your location',
                    ),
                    _suggestionWidget(
                      image: 'assets/images/celebrate.png',
                      title: 'Event Services',
                      subTitle: 'Best of your location',
                    ),
                  ],
                ),
              if (_searchText.isNotEmpty)
                Column(
                  children: _searchResults.map((item) {
                    return SearchItem(model: item);
                  }).toList(),
                ),
              SizedBox(height: 72.h),
            ],
          ),
        ),
      ),
    );
  }
}
