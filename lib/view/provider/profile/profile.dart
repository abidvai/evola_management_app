import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/service.dart';
import 'package:evola/view/chat/chat_details.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/view/service/model/view_seller_model.dart';
import 'package:evola/view/service/widgets/glass_container.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProviderProfileScreen extends StatefulWidget {
  final ViewSellerDetailsModel sellerDetailsModel;

  const ProviderProfileScreen({super.key, required this.sellerDetailsModel});

  @override
  State<ProviderProfileScreen> createState() => _ProviderProfileScreenState();
}

class _ProviderProfileScreenState extends State<ProviderProfileScreen> {
  late ChatDetailsController chatDetailsController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      chatDetailsController = Get.put(ChatDetailsController());
    });
  }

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

  Widget _sectionHeader({required String name, required VoidCallback onTap}) {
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
              // GestureDetector(
              //   onTap: onTap,
              //   child: Text(
              //     'See All',
              //     style: TextStyle(color: AppColors.primary, fontSize: 14.sp),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }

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
                        padding: EdgeInsets.all(1.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primary,
                            width: 3,
                          ),
                        ),
                        child: ClipOval(
                          child: Image(
                            height: 130.h,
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
                SizedBox(height: 24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26.w),

                  /// Messages Options
                  child: PrimaryButton(
                    text: 'Message',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatDetailsScreen(
                            sellerDetailsModel: widget.sellerDetailsModel,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                _sectionHeader(name: '$title\'s Services', onTap: () {}),
                SizedBox(
                  height: 210.h,
                  child: ListView.separated(
                    padding: EdgeInsets.only(left: 20.w),
                    scrollDirection: Axis.horizontal,
                    // physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final service =
                          widget.sellerDetailsModel.services?[index];
                      return _serviceCard(service!);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 20.h);
                    },
                    itemCount: widget.sellerDetailsModel.services?.length ?? 0,
                  ),
                ),
                _sectionHeader(name: '$title\'s Reviews', onTap: () {}),
                Wrap(
                  direction: Axis.horizontal,
                  children: (widget.sellerDetailsModel.reviews ?? [])
                      .map((item) => _reviewCard(item))
                      .toList(),
                ),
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
      width: 340.w,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary, width: 1),
        borderRadius: BorderRadius.circular(12.r),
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

  Widget _serviceCard(Service service) {
    return Container(
      width: 164.w,
      margin: EdgeInsets.only(right: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              Hero(
                tag: service.id ?? 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: FadeInImage.assetNetwork(
                    width: 164.w,
                    height: 126.h,
                    fit: BoxFit.cover,
                    placeholder: 'assets/images/logo.png',
                    image: service.coverPhoto!,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Container(
            child: Text(
              service.title ?? 'unknown',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Text(
                '\$${service.price.toString()}',
                style: TextStyle(color: AppColors.deselected, fontSize: 15.sp),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 2.h, right: 4.w),
                child: Icon(
                  Icons.star_rate_rounded,
                  size: 20,
                  color: Colors.yellow[600],
                ),
              ),
              Text(
                '${service.averageRating.toString()}',
                style: TextStyle(color: AppColors.deselected, fontSize: 15.sp),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
