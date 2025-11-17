import 'dart:developer';
import 'dart:ui';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/home/services_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/customer/favorite/controller/favourite_controller.dart';
import 'package:evola/view/provider/profile/profile.dart';
import 'package:evola/view/service/controller/service_detail_controller.dart';
import 'package:evola/view/service/order_preview.dart';
import 'package:evola/view/service/widgets/description_hide.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:evola/view/service/widgets/review.dart';
import 'package:evola/view/service/widgets/service_sub_option.dart';
import 'package:evola/widgets/heart_beat_animation.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../widgets/input_field_v_one.dart';
import '../customer/home/controller/homeTabController.dart';

class ServiceDetailsEx extends StatefulWidget {
  final ServicesModel model;

  const ServiceDetailsEx({super.key, required this.model});

  @override
  State<ServiceDetailsEx> createState() => _ServiceDetailsState();
}

class _ServiceDetailsState extends State<ServiceDetailsEx> {
  ScrollController _scrollController = ScrollController();
  final HomeTabController homeController = Get.find<HomeTabController>();
  late ServiceDetailsController serviceDetailsController;
  late FavouriteController favouriteController;

  double coverOpacity = 0;

  bool _showControls = true;

  @override
  void initState() {
    super.initState();

    serviceDetailsController = Get.put(
      tag: widget.model.id.toString(),
      ServiceDetailsController(serviceId: widget.model.id!),
    );

    favouriteController = Get.put(Get.find<FavouriteController>());

    _scrollController.addListener(() {
      if (_scrollController.offset > 50) {
        if (_showControls) {
          setState(() {
            _showControls = false;
          });
        }
      } else {
        if (!_showControls) {
          setState(() {
            _showControls = true;
          });
        }
      }

      if (_scrollController.offset > 320) return;

      setState(() {
        coverOpacity = _scrollController.offset / 10;
      });
    });
  }

  double calculateScrollFactor(double a) {
    if (a <= 0) return 0;
    if (a >= 320) return 1;
    return a / 320;
  }

  Widget _ratingReviewBasic() {
    return Row(
      children: [
        Container(
          width: (1.sw - 40.w - 2.w) / 3,
          child: Column(
            children: [
              Text(
                widget.model.averageRating.toString(),
                style: TextStyle(
                  color: Color(0xffDF8506),
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Avg. Rating',
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
              ),
            ],
          ),
        ),
        Container(width: 1.w, height: 48.h, color: AppColors.border),
        Container(
          width: (1.sw - 40.w - 2.w) / 3,
          child: Column(
            children: [
              Image.asset(
                'assets/images/verified.png',
                width: 28.w,
                height: 28.w,
              ),
              SizedBox(height: 6.h),
              Text(
                'Verified Seller',
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
              ),
            ],
          ),
        ),
        Container(width: 1.w, height: 48.h, color: AppColors.border),
        Container(
          width: (1.sw - 40.w - 2.w) / 3,
          child: Column(
            children: [
              Text(
                serviceDetailsController.serviceDetails.value?.reviews?.length.toString() ?? '0',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Reviews',
                style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _includedWidget({required String title, required String description}) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.done_all_rounded, size: 16, color: AppColors.primary),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(color: AppColors.hintText, fontSize: 14.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topInteractions() {
    return Container(
      width: double.infinity,
      height: 302.h,
      child: _showControls
          ? Column(
              children: [
                SafeArea(
                  bottom: false,
                  child: Row(
                    children: [
                      SizedBox(width: 16.w),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: GlassContainer(
                          width: 40.w,
                          height: 40.w,
                          borderRadius: 20.r,
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 16.w,
                            color: AppColors.surface,
                          ),
                        ),
                      ),
                      Spacer(),
                      Obx(() {
                        final service = homeController.serviceList
                            .firstWhereOrNull((e) => e.id == widget.model.id);

                        final isFav = service?.savedAsFavourite ?? false;

                        return Container(
                          margin: EdgeInsets.all(5.h),
                          width: 35,
                          height: 35,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                if (!isFav) {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        _showFavModal(context),
                                  );
                                }
                              },
                              icon: isFav
                                  ? Icon(Icons.favorite, color: Colors.red)
                                  : Icon(
                                      Icons.favorite_border_outlined,
                                      color: Colors.white,
                                      size: 25.h,
                                    ),
                            ),
                          ),
                        );
                      }),
                      SizedBox(width: 16.w),
                    ],
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GlassContainer(
                      padding: EdgeInsets.symmetric(
                        vertical: 4.w,
                        horizontal: 12.w,
                      ),
                      child: Text(
                        '1 / 20',
                        style: TextStyle(
                          color: AppColors.surface,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                  ],
                ),
                SizedBox(width: double.infinity, height: 36.h),
              ],
            )
          : null,
    );
  }

  Widget _profileWidget() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.border),
          bottom: BorderSide(color: AppColors.border),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(24.r),
            child: Image.network(
              widget.model.seller?.photo ?? '',
              width: 48.w,
              height: 48.w,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.person);
              },
            ),
          ),
          SizedBox(width: 16.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.model.seller?.fullName ?? '',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _orderWidget() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(top: 18.h, left: 20.w, right: 20.w),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
          color: AppColors.surface,
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Text(
                '\$${widget.model.price.toString()}',
                style: TextStyle(
                  color: AppColors.text,

                  fontSize: 21.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 4.w),
              Text(
                'USD',
                style: TextStyle(color: AppColors.hintText, fontSize: 16.sp),
              ),
              Spacer(),
              PrimaryButton(
                text: 'Book Now',
                width: 156.w,
                height: 48.h,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderPreviewScreen(
                        servicesDetailsModel:
                            serviceDetailsController.serviceDetails.value!,
                        serviceDetailsController: serviceDetailsController,
                      ),
                    ),
                  );
                },
                textStyle: TextStyle(
                  color: AppColors.surface,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Stack(
          children: [
            Material(
              color: Colors.transparent,
              child: Hero(
                tag: widget.model.id ?? 0,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: coverOpacity,
                    sigmaY: coverOpacity,
                  ),
                  child: Image.network(
                    widget.model.coverPhoto ?? '',
                    width: double.infinity,
                    height: 320.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  _topInteractions(),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28.r),
                        topRight: Radius.circular(28.r),
                      ),
                      color: AppColors.surface,
                    ),
                    padding: EdgeInsets.only(
                      left: 20.w,
                      right: 20.w,
                      top: 28.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          widget.model.title ?? '',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        Text(
                          widget.model.location ?? 'usa',
                          style: TextStyle(
                            color: AppColors.hintText,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 36.h),
                        _ratingReviewBasic(),
                        SizedBox(height: 24.h),
                        GestureDetector(
                          onTap: () async {
                            await serviceDetailsController.fetchSellerDetail(serviceDetailsController.serviceDetails.value?.seller?.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) {
                                  return ProviderProfileScreen(
                                    sellerDetailsModel: serviceDetailsController
                                        .sellerDetails
                                        .value!,
                                  );
                                },
                              ),
                            );
                          },
                          child: _profileWidget(),
                        ),
                        SizedBox(height: 24.h),
                        Obx(() {
                          final additional =
                              serviceDetailsController
                                  .serviceDetails
                                  .value
                                  ?.additionals ??
                              [];

                          if (additional.isEmpty) {
                            return SizedBox();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Chose what you need',
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 24.h),

                              ListView.separated(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: additional.length,
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 6.h),
                                itemBuilder: (context, index) {
                                  return ServiceSubOption(
                                    serviceDetailsController:
                                        serviceDetailsController,
                                    additional: additional[index],
                                    index: index,
                                  );
                                },
                              ),
                            ],
                          );
                        }),
                        SizedBox(height: 24.h),
                        Text(
                          'What\'s Included?',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        _includedWidget(
                          title: 'Mapping Room',
                          description:
                              'Dusting, vacuuming, and mopping all rooms',
                        ),
                        _includedWidget(
                          title: 'Sanitization',
                          description:
                              'Bathroom sanitization (toilets, tubs, sinks, mirrors)',
                        ),
                        _includedWidget(
                          title: 'Cleaning',
                          description:
                              'Kitchen cleaning (counters, stovetops, exteriors of appliances)',
                        ),
                        _includedWidget(
                          title: 'Optional',
                          description:
                              'Interior windows, fridge, and oven cleaning',
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          'Description',
                          style: TextStyle(
                            color: AppColors.text,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: 18.h),
                        DescriptionHidden(
                          description: widget.model.description ?? '',
                        ),
                        SizedBox(height: 36.h),

                        Obx(() {
                          final reviews =
                              serviceDetailsController
                                  .serviceDetails
                                  .value
                                  ?.reviews ??
                              [];
                          log(reviews.toString());
                          log(reviews.length.toString());

                          if (reviews.isEmpty) return SizedBox();
                          return SizedBox(
                            height: 220.h,
                            child: ListView.builder(
                              shrinkWrap: true,
                              // physics: NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemCount: reviews.length,
                              itemBuilder: (context, index) {
                                return ReviewWidget(review: reviews[index]);
                              },
                            ),
                          );
                        }),

                        SizedBox(height: 96.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _orderWidget(),
          ],
        ),
      ),
    );
  }

  Widget _showFavModal(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Choose a list title',
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.text.withValues(alpha: 0.7),
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: Obx(() {
          final favList = favouriteController.userCreatedFavList;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (favList.isEmpty)
                  Center(
                    child: Text(
                      'No favourite lists yet',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                else
                  SizedBox(
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: favList.length,
                      itemBuilder: (context, index) {
                        final favTitle = favList[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              title: Text(
                                favTitle,
                                style: TextStyle(fontSize: 18.sp),
                              ),
                              contentPadding: EdgeInsets.zero,
                              onTap: () async {
                                favouriteController.addFavService(
                                  widget.model.id ?? -1,
                                  favTitle,
                                );
                                favouriteController.toggleFav(widget.model.id!);
                                Navigator.pop(context);
                              },
                            ),
                            SizedBox(height: 4.h),
                            Divider(thickness: 1.h),
                            SizedBox(height: 4.h),
                          ],
                        );
                      },
                    ),
                  ),
                SizedBox(height: 16.h),

                PrimaryButton(
                  text: 'Create new list',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        /// Add a title
                        ///
                        return AlertDialog(
                          title: Text('Create new list'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InputFieldVOne(
                                hintText: 'List title..',
                                controller: favouriteController.saveFavTitle,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                  borderSide: BorderSide(
                                    color: Colors.black54,
                                    width: 1,
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Cancel'),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: FilledButton(
                                      onPressed: () {
                                        final title = favouriteController
                                            .saveFavTitle
                                            .text
                                            .trim();
                                        if (title.isNotEmpty) {
                                          favouriteController.userCreatedFavList
                                              .add(title);
                                          favouriteController.addFavItemLocally(
                                            title,
                                          );
                                        }
                                        favouriteController.saveFavTitle
                                            .clear();
                                        Navigator.pop(context);
                                      },
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Colors.indigo,
                                      ),
                                      child: Text('Save'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),

                SizedBox(height: 8.h),
                Center(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel'),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
