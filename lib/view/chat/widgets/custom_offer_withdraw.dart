import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/constants/enum/offer_status.dart';
import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/view/provider/order/provider_order_screen.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/date_formatter.dart';
import '../../../utils/time_formatter.dart';
import '../model/offer_activity.dart';

class CustomOfferWithdraw extends StatelessWidget {
  final ChatsModel chatsModel;
  final ChatDetailsController chatDetailsController;

  const CustomOfferWithdraw({
    super.key,
    required this.chatsModel,
    required this.chatDetailsController,
  });

  Widget _infoOption({
    required String image,
    required String feature,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          SvgPicture.asset(
            image,
            width: 20.w,
            height: 20.w,
            color: AppColors.text,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: AppColors.text,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWithdrawn = chatsModel.offer?.status == OfferStatus.Withdrawn.name;
    final isAccepted = chatsModel.offer?.status == OfferStatus.Accepted.name;
    final isDeclined = chatsModel.offer?.status == OfferStatus.Declined.name;

    return Column(
      children: [
        SizedBox(height: 10.h,),
        Text(
          'you sent custom offer to ${chatsModel.receiver?.fullName?.split(" ").last ?? ''} wait for response',
          style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 6.h),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
          ),
          padding: EdgeInsets.all(12.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Offer Details',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                chatsModel.offer?.description ?? '',
                style: TextStyle(
                  color: AppColors.text,
                  height: 1.6,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 24.h),
              _infoOption(
                feature: 'Event Time',
                value: TimeFormatter.formatTime(
                  chatsModel.offer?.eventTime ?? '',
                ),
                image: 'assets/icons/clock.svg',
              ),
              _infoOption(
                feature: 'Event Date',
                value: DateFormatter.formatDate(chatsModel.offer!.eventDate),
                image: 'assets/icons/calender.svg',
              ),
              _infoOption(
                feature: 'Location',
                value: chatsModel.offer?.location ?? '',
                image: 'assets/icons/location.svg',
              ),
              SizedBox(height: 24.h),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                padding: EdgeInsets.all(12.w),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: CachedNetworkImage(
                        width: 84.w,
                        height: 72.h,
                        imageUrl: chatsModel.offer?.service?.coverPhoto ?? '',
                        placeholder: (context, url) {
                          return Container(
                            height: 72.h,
                            width: 84.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: Colors.grey.withValues(alpha: 0.5),
                            ),
                          );
                        },
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chatsModel.offer?.service?.title ?? '',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            chatsModel.offer?.price ?? '0.0',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              if (isAccepted && !isWithdrawn && !isDeclined)
                PrimaryButton(
                  text:
                      '${chatsModel.receiver?.fullName?.split(" ").last ?? ''} accept you request',
                  backgroundColor: Colors.blue.withValues(alpha: 0.3),
                  textStyle: TextStyle(
                    color: Colors.blue.withValues(alpha: 0.7),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProviderOrderScreen()),
                    );
                  },
                )
              else ...[
                if (isWithdrawn)
                  PrimaryButton(
                    disabled: true,
                    text: 'Withdrawn',
                    backgroundColor: Colors.red.shade200,
                    textStyle: TextStyle(
                      color: Color(0xffDB3D40),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                // If Declined
                if (isDeclined)
                  PrimaryButton(
                    disabled: true,
                    text: 'Declined',
                    backgroundColor: Colors.red.shade200,
                    textStyle: TextStyle(
                      color: Color(0xffDB3D40),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                if (!isAccepted && !isWithdrawn && !isDeclined)
                  PrimaryButton(
                    disabled: false,
                    text: "Withdraw Offer",
                    backgroundColor: Color(0xffFFE5E6),
                    textStyle: TextStyle(
                      color: Color(0xffDB3D40),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    onTap: () {
                      final model = OfferActivity(
                        type: "chat.update_offer",
                        messageId: chatsModel.id!,
                        status: OfferStatus.Withdrawn.name,
                      );
                      chatDetailsController.setOfferActivity(model);
                    },
                  ),
              ],

              // isWithdrawn
              //     ? PrimaryButton(
              //         disabled: isWithdrawn,
              //         text: 'Withdrawn',
              //         backgroundColor: Colors.red.shade200,
              //         textStyle: TextStyle(
              //           color: Color(0xffDB3D40),
              //           fontSize: 14.sp,
              //           fontWeight: FontWeight.w500,
              //         ),
              //       )
              //     : PrimaryButton(
              //         disabled: isWithdrawn,
              //         text: "Withdraw Offer",
              //         backgroundColor: Color(0xffFFE5E6),
              //         textStyle: TextStyle(
              //           color: Color(0xffDB3D40),
              //           fontSize: 14.sp,
              //           fontWeight: FontWeight.w500,
              //         ),
              //         onTap: () {
              //           final model = OfferActivity(
              //             type: "chat.update_offer",
              //             messageId: chatsModel.id!,
              //             status: OfferStatus.Withdrawn.name,
              //           );
              //           chatDetailsController.setOfferActivity(model);
              //         },
              //       ),
              //
              // if (isAccepted && !isWithdrawn && !isDeclined)
              //   ,
            ],
          ),
        ),
        SizedBox(height: 28.h),
      ],
    );
  }
}
