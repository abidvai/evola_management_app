import 'package:evola/constants/app_colors.dart';
import 'package:evola/env.dart';
import 'package:evola/model/chat/chat_join_model.dart';
import 'package:evola/model/service.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/chat/select_service.dart';
import 'package:evola/view/provider/home/model/provider_service_model.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/view/provider/message/controller/custom_offer_controller.dart';
import 'package:evola/view/provider/message/model/offer_request_model.dart';
import 'package:evola/widgets/google_map.dart';
import 'package:evola/widgets/input_field_v_one.dart';
import 'package:evola/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../model/chat/conversion_list_model.dart';
import '../provider/home/controller/my_service_controller.dart';

class CustomOfferScreen extends StatelessWidget {
  final ConversationListModel? chats;

  CustomOfferScreen({super.key, this.chats});

  final CustomOfferController customOfferController = Get.put(
    CustomOfferController(),
  );

  final MyServiceController myServiceController = Get.put(
    MyServiceController(),
  );

  final ChatDetailsController chatDetailsController = Get.put(
    ChatDetailsController(),
  );

  @override
  Widget build(BuildContext context) {
    final _header = SafeArea(
      bottom: false,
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
            'Custom Offer',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacer(flex: 2),
        ],
      ),
    );

    void _selectLocation() {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) {
            return Obx(() {
              return GoogleMapScreen(
                apiKey: EnvHandler.load().googleMapApiKey,
                initialPosition:
                    customOfferController.selectedLocation.value == null
                    ? null
                    : customOfferController.selectedLocation.value!.position,
                onLocationSelect: (location) {
                  customOfferController.selectedLocation.value = location;

                  Navigator.of(context).pop();
                },
              );
            });
          },
        ),
      );
    }

    Widget _timeSelectorWidget() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Time',
            style: TextStyle(
              color: Color(0xff4A4A4A),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h),
          GestureDetector(
            onTap: () async {
              final time = await showTimePicker(
                context: context,
                initialTime: TimeOfDay(hour: 9, minute: 30),
              );
              customOfferController.selectedTime.value = time!.format(context);
            },
            child: Container(
              width: (1.sw - 40.w - 12.w) / 2,
              height: 48.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/icons/clock.svg',
                    width: 20.w,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      customOfferController.selectedTime.value.isEmpty
                          ? 'Select'
                          : customOfferController.selectedTime.value,
                      style: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    Widget _dateSelectorWidget() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Date',
            style: TextStyle(
              color: Color(0xff4A4A4A),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h),
          Obx(() {
            return GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  firstDate: DateTime(1980),
                  lastDate: DateTime(2050),
                  initialDate: DateTime.now(),
                );
                if (date == null) return;

                customOfferController.selectedDate.value =
                    date.millisecondsSinceEpoch;
              },
              child: Container(
                width: (1.sw - 40.w - 12.w) / 2,
                height: 48.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(8.r),
                  color: Colors.transparent,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/calender.svg',
                      width: 20.w,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        customOfferController.selectedDate.value == 0
                            ? 'Select'
                            : utils.prettyDate(
                                customOfferController.selectedDate.value,
                              ),
                        style: TextStyle(
                          color: AppColors.hintText,
                          fontSize: 14.sp,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      );
    }

    Widget _serviceWidget(ProviderServiceModel service) {
      return GestureDetector(
        onTap: () {
          customOfferController.selectedService.value?.id == service.id;
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(10.w),
          margin: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 18.h),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Color(0xff242424).withValues(alpha: 0.1),
                blurRadius: 20.w,
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.network(
                  service.coverPhoto ?? '',
                  height: 80.w,
                  width: 112.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 18.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.title ?? '',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      '\$${service.price}',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _header,
                    SizedBox(height: 36.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Select Service',
                          style: TextStyle(
                            color: Color(0xff4A4A4A),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return SelectServiceScreen(
                                    controller: myServiceController,
                                    customOfferController:
                                        customOfferController,
                                  );
                                },
                              ),
                            );
                          },
                          child: Text(
                            'Change',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                  ],
                ),
              ),

              Obx(() {
                if (customOfferController.selectedService.value == null) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return SelectServiceScreen(
                              controller: myServiceController,
                              customOfferController: customOfferController,
                            );
                          },
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 112.h,
                      margin: EdgeInsets.symmetric(horizontal: 20.w),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16.w),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xff242424).withValues(alpha: 0.1),
                            blurRadius: 20.r,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'Select',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                } else {
                  return _serviceWidget(
                    customOfferController.selectedService.value!,
                  );
                }
              }),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.h),
                    InputFieldVOne(
                      title: 'Description',
                      hintText: 'Your description goes here...',
                      controller: customOfferController.descriptionController,
                      minLines: 4,
                      maxLines: 4,
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Select Location',
                      style: TextStyle(
                        color: Color(0xff4A4A4A),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Obx(() {
                      return GestureDetector(
                        onTap: _selectLocation,
                        child: Container(
                          width: double.infinity,
                          height: 48.h,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.border),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/location.svg',
                                width: 24.w,
                                color: AppColors.primary,
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Text(
                                  customOfferController
                                              .selectedLocation
                                              .value ==
                                          null
                                      ? 'Select address'
                                      : customOfferController
                                            .selectedLocation
                                            .value!
                                            .name,
                                  style: TextStyle(
                                    color: AppColors.hintText,
                                    fontSize: 14.sp,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    SizedBox(height: 24.h),
                    Obx(() {
                      return Row(
                        children: [
                          _timeSelectorWidget(),
                          SizedBox(width: 12.w),
                          _dateSelectorWidget(),
                        ],
                      );
                    }),
                    SizedBox(height: 24.h),
                    Text(
                      'Price',
                      style: TextStyle(
                        color: Color(0xff4A4A4A),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Container(
                      width: double.infinity,
                      height: 48.h,
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'assets/icons/dollar.svg',
                            height: 20.w,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: TextField(
                              controller: customOfferController.priceController,
                              decoration: InputDecoration(
                                isDense: true,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                hintText: '00.00',
                                hintStyle: TextStyle(
                                  color: AppColors.hintText,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 48.h),
                    Row(
                      children: [
                        Expanded(
                          child: PrimaryButton(
                            text: 'Reset',
                            onTap: () {
                              customOfferController.clearAll();
                            },
                            disabled: true,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: PrimaryButton(
                            text: 'Send Offer',
                            onTap: () {
                              if (customOfferController.selectedService.value == null ||
                                  customOfferController.descriptionController.text.isEmpty ||
                                  customOfferController.selectedLocation.value == null ||
                                  customOfferController.selectedTime.value.isEmpty ||
                                  customOfferController.selectedDate.value == 0 ||
                                  customOfferController.priceController.text.isEmpty) {
                                utils.showCustomToast(text: 'Please fill up all the fields');
                                return;
                              }

                              final service = customOfferController.selectedService.value!;
                              final data = OfferRequest(
                                type: 'chat.message',
                                receiver: chats?.chatWith?.id ?? chatDetailsController.chatJoinData.value!.receiver,
                                service: service.id!,
                                conversation: chats?.id ??  chatDetailsController.chatJoinData.value!.conversation,
                                messageType: 'Offer',
                                offerData: OfferData(
                                  description: customOfferController.descriptionController.text,
                                  location: customOfferController.selectedLocation.value!.name,
                                  placeId: customOfferController.selectedLocation.value!.placeId,
                                  latitude: customOfferController.selectedLocation.value!.position.latitude.toString(),
                                  longitude: customOfferController.selectedLocation.value!.position.longitude.toString(),
                                  eventTime: TimeFormatter.convertTo24(customOfferController.selectedTime.value),
                                  eventDate: formatIntDateForBackend(customOfferController.selectedDate.value),
                                  price: customOfferController.priceController.text,
                                ),
                              );

                              customOfferController.sentOffer(data);
                              myRoutes.pop();
                            },
                          ),
                        )

                      ],
                    ),
                    SizedBox(height: 96.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String formatIntDateForBackend(int timestamp) {
  final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
  return "${date.year.toString().padLeft(4, '0')}-"
      "${date.month.toString().padLeft(2, '0')}-"
      "${date.day.toString().padLeft(2, '0')}";
}
