import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/customer/home/widgets/popular_destination_card.dart';
import 'package:evola/view/customer/home/widgets/resent_review_card.dart';
import 'package:evola/view/customer/home/widgets/option_selector.dart';
import 'package:evola/view/customer/home/widgets/search_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  String _selectedOption = 'home';

  Widget _sectionHeader({required String name}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      margin: EdgeInsets.only(top: 28.h, bottom: 16.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () {
                  //TODO:
                },
                child: Text(
                  'See All',
                  style: TextStyle(color: AppColors.primary, fontSize: 14.sp),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<ServiceModel> _resentReviews = [
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_1.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_2.png',
      price: 150,
      rating: 4.5,
      title: 'Photography services',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_3.png',
      price: 200,
      rating: 4.5,
      title: 'Grooming expert',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_4.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
  ];

  List<ServiceModel> _popularDestinations = [
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_5.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_6.png',
      price: 150,
      rating: 4.5,
      title: 'Photography services',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_7.png',
      price: 200,
      rating: 4.5,
      title: 'Grooming expert',
    ),
    ServiceModel(
      favorite: false,
      image: 'assets/images/temp/service_8.png',
      price: 150,
      rating: 4.5,
      title: 'Rose garden wedding',
    ),
  ];

  List<ServiceModel> _popularServices = [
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

  Future<void> _refreshPage() async {
    await Future.delayed(Duration(seconds: 2), () {
      return null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LiquidPullToRefresh(
      onRefresh: _refreshPage,
      height: 124,
      showChildOpacityTransition: false,
      animSpeedFactor: 2.0,
      color: AppColors.surface,
      backgroundColor: AppColors.border,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xff3A0067).withValues(alpha: 0.12),
                      blurRadius: 24.h,
                      offset: Offset(0, 9.h),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SafeArea(child: SizedBox(height: 16.h), bottom: false),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SearchPlaceholder(),
                    ),
                    SizedBox(height: 24.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          OptionSelector(
                            image: 'home',
                            name: 'Home',
                            onClick: () {
                              setState(() {
                                _selectedOption = 'home';
                              });
                            },
                            selected: _selectedOption == 'home',
                          ),
                          OptionSelector(
                            image: 'event',
                            name: 'Event Location',
                            onClick: () {
                              setState(() {
                                _selectedOption = 'event';
                              });
                            },
                            selected: _selectedOption == 'event',
                          ),
                          OptionSelector(
                            image: 'services',
                            name: 'Services',
                            onClick: () {
                              setState(() {
                                _selectedOption = 'services';
                              });
                            },
                            selected: _selectedOption == 'services',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _sectionHeader(name: 'Recently Reviewed'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 16.w),
                    ..._resentReviews.map((item) {
                      return ResentReviewCard(model: item);
                    }).toList(),
                    SizedBox(width: 16.w),
                  ],
                ),
              ),
              _sectionHeader(name: 'Popular Destinations'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 16.w),
                    ..._popularDestinations.map((item) {
                      return PopularDestinationCard(model: item);
                    }).toList(),
                    SizedBox(width: 16.w),
                  ],
                ),
              ),
              _sectionHeader(name: 'Popular Services'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(width: 16.w),
                    ..._popularServices.map((item) {
                      return PopularDestinationCard(model: item);
                    }).toList(),
                    SizedBox(width: 16.w),
                  ],
                ),
              ),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }
}
