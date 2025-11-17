import 'package:evola/common_widget/see_all_screen.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/customer/home/controller/homeTabController.dart';
import 'package:evola/view/customer/home/controller/service_tab_controller.dart';
import 'package:evola/view/customer/home/popular_service_all.dart';
import 'package:evola/view/customer/home/widgets/resent_review_card.dart';
import 'package:evola/view/customer/home/widgets/option_selector.dart';
import 'package:evola/view/customer/home/widgets/search_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import '../../../common_widget/Service_showing_card.dart';
import '../../../services/services_api.dart';
import 'controller/search_controller.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final HomeTabController homeController = Get.put(HomeTabController());
  final ServiceTabController serviceTabController = Get.put(
    ServiceTabController(),
  );
  final SearchControllerEx searchController = Get.put(SearchControllerEx());
  String _selectedOption = 'home';

  @override
  void initState() {
    super.initState();
  }

  Widget _sectionHeader({required String name, required VoidCallback onTap}) {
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
                  color: AppColors.primary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: onTap,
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
      title: 'Photography api_services',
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


  Future<void> _refreshPage() async {
    await homeController.fetchServices();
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
      child: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                                  _homeTab();
                                });
                              },
                              selected: _selectedOption == 'home',
                            ),
                            OptionSelector(
                              image: 'event',
                              name: 'Events',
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
                      SizedBox(height: 16.h),

                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: _selectedOption == 'home'
                            ? _homeTab()
                            : _selectedOption == 'event'
                            ? _eventTab()
                            : _serviceTab(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _homeTab() {
    return Column(
      children: [
        _sectionHeader(
          name: 'Recently Reviewed',
          onTap: () {
            //TODO:
          },
        ),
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
        _sectionHeader(name: 'Popular Events', onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PopularServiceAll(type: 'Event'),
            ),
          );
        }),
        Obx(() {
          if (homeController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (homeController.eventService.isEmpty) {
            return Center(child: Text('No Data to show'));
          } else {
            return Container(
              height: 180.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16),

                itemCount: homeController.eventService.length >= 5
                    ? 5
                    : homeController.eventService.length,
                itemBuilder: (context, index) {
                  final service = homeController.eventService[index];
                  return ServiceShowingCard(model: service);
                },
              ),
            );
          }
        }),

        _sectionHeader(
          name: 'Popular Services',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PopularServiceAll(type: 'Service'),
              ),
            );
          },
        ),
        Obx(() {
          if (homeController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (homeController.onlyService.isEmpty) {
            return Center(child: Text('No Data to show'));
          } else {
            return Container(
              height: 180.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16),

                itemCount: homeController.onlyService.length >= 5
                    ? 5
                    : homeController.onlyService.length,
                itemBuilder: (context, index) {
                  final service = homeController.onlyService[index];
                  return ServiceShowingCard(model: service);
                },
              ),
            );
          }
        }),
      ],
    );
  }

  Widget _eventTab() {
    return Obx(() {
      if (homeController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      } else if (homeController.eventService.isEmpty) {
        return SizedBox(height: 1.sh, child: Text('No service found'));
      } else {
        return GridView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.fromLTRB(20, 8, 10, 10),
          scrollDirection: Axis.vertical,
          itemCount: homeController.eventService.length,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 5.h,
            mainAxisExtent: 190.h,
            crossAxisSpacing: 2.w,
          ),
          itemBuilder: (context, index) {
            final service = homeController.eventService[index];
            return ServiceShowingCard(model: service);
          },
        );
      }
    });
  }

  Widget _serviceTab() {
    return Obx(() {
      if (serviceTabController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      } else if (serviceTabController.categoryList.isEmpty) {
        return Center(child: Text('No categories found'));
      } else {
        return Column(
          children: [
            ...List.generate(serviceTabController.categoryList.length, (index) {
              final category = serviceTabController.categoryList[index];

              //TODO: category wise services show
              return FutureBuilder(
                future: ServiceSectionApi().getServiceByCategory(
                  category.title ?? '',
                ),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return CircularProgressIndicator();
                  }
                  final services = snapshot.data?.data ?? [];
                  if (services.isEmpty) return SizedBox.shrink();

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeader(
                        name: category.title ?? '',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SeeAllScreen(
                                title: category.title ?? '',
                                serviceList: snapshot.data?.data ?? [],
                              ),
                            ),
                          );
                        },
                      ),
                      Container(
                        clipBehavior: Clip.none,
                        height: 190.h,
                        width: double.infinity,
                        child: ListView.builder(
                          padding: EdgeInsets.only(left: 16.h),
                          scrollDirection: Axis.horizontal,
                          itemCount: services.length,
                          itemBuilder: (context, index) {
                            return ServiceShowingCard(model: services[index]);
                          },
                        ),
                      ),
                    ],
                  );
                },
              );
            }),
          ],
        );
      }
    });
  }
}
