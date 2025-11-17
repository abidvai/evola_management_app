import 'package:evola/common_widget/Service_showing_card.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/service/model/view_seller_model.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:evola/view/service/widgets/review.dart';
import 'package:evola/widgets/image_uploader_v_one.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProviderProfileScreen extends StatefulWidget {
  final ViewSellerDetailsModel sellerDetailsModel;

  const ProviderProfileScreen({super.key, required this.sellerDetailsModel});

  @override
  State<ProviderProfileScreen> createState() => _ProviderProfileScreenState();
}

class _ProviderProfileScreenState extends State<ProviderProfileScreen> {
  Widget _ratingReviewBasic() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Container(
            width: (1.sw - 40.w - 2.w) / 3,
            child: Column(
              children: [
                Text(
                  widget.sellerDetailsModel.averageRating ?? '0.0',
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
                  'Verified',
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
                  widget.sellerDetailsModel.reviewsCount.toString(),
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
      ),
    );
  }

  Widget _sectionHeader({required String name}) {
    return Container(
      margin: EdgeInsets.only(top: 36.h, bottom: 16.h, left: 20.w, right: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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

  List<ServiceModel> _userServices = [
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
      title: 'Photography api_services',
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

  @override
  Widget build(BuildContext context) {
    final title = widget.sellerDetailsModel.fullName?.split(' ').first;

    return Scaffold(
      body: SafeArea(
        bottom: true,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: AppColors.surface,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24.r),
                            bottomRight: Radius.circular(24.r),
                          ),
                          child: Image.network(
                            widget.sellerDetailsModel.coverPhoto ?? '',
                            width: double.infinity,
                            height: 220.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 62.h),
                      ],
                    ),
                    Center(
                      child: Container(
                        margin: EdgeInsets.only(top: 170.h),
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primary,
                            width: 3,
                          ),
                        ),
                        child: ClipOval(
                          child: Image(
                            height: 120.h,
                            width: 130.h,
                            fit: BoxFit.cover,
                            image:
                                widget.sellerDetailsModel.photo != null &&
                                    widget.sellerDetailsModel.photo!.isNotEmpty
                                ? NetworkImage(widget.sellerDetailsModel.photo!)
                                : AssetImage('assets/images/placeholder.png')
                                      as ImageProvider,
                          ),
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: 36.w, left: 20.w),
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
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                Text(
                  widget.sellerDetailsModel.fullName ?? '',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 24.h),
                _ratingReviewBasic(),
                _sectionHeader(name: '$title\'s Services'),

                // ...?widget.sellerDetailsModel.services?.map((e) {
                //   return ServiceShowingCard(model: e,);
                // }).toList(),

                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: [
                //       // SizedBox(width: 20.w),
                //       // ..._userServices.map((item) {
                //       //   return PopularDestinationCard(model: item);
                //       // }).toList(),
                //       // SizedBox(width: 20.w),
                //     ],
                //   ),
                // ),
                _sectionHeader(name: '$title\'s Reviews'),
                SizedBox(height: 8.h),
                Wrap(
                  direction: Axis.horizontal,
                  children: (widget.sellerDetailsModel.reviews ?? [])
                      .map((item) => _reviewCard(item))
                      .toList(),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _reviewCard(Review review) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      width: 320.w,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 1),
        borderRadius: BorderRadius.circular(12.r)
      ),
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Image.network(
                  review.user?.photo ?? '',
                  width: 40.w,
                  height: 40.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) {
                    return Icon(Icons.broken_image_outlined);
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    review.user?.fullName ?? 'unknown',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  //TODO: reviews show if get from api
                  Row(
                    children: [
                      ...List.generate(5, (index) {
                        return Icon(
                          Icons.star_rate_rounded,
                          size: 16.w,
                          color: index == 4
                              ? AppColors.hintText
                              : Colors.deepOrange,
                        );
                      }),
                      SizedBox(width: 6.w),
                    ],
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 18.h),
          Text(
            review.text ?? '',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
