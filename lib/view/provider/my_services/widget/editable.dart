import 'package:evola/view/provider/boost/controller/boost_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../widgets/primary_button.dart';
import '../../boost/boost_modal.dart';
import '../../home/controller/my_service_controller.dart';
import '../../home/model/provider_service_model.dart';
import '../edit_service.dart';

Widget editable(
  MyServiceController myServiceController,
  ProviderServiceModel service,
  BuildContext context,
  BoostController boostController,
) {
  return Visibility(
    visible: myServiceController.isEditable.value,
    child: Container(
      margin: EdgeInsets.only(top: 10.h),
      child: Row(
        children: [
          Expanded(
            child: PrimaryButton(
              text: 'Delete',
              height: 36.h,
              borderRadius: BorderRadius.circular(10.r),
              backgroundColor: Color(0xffFFE6E6),
              textStyle: TextStyle(color: Color(0xff580303), fontSize: 14.sp),
              onTap: () async {
                showDialog(context: context, builder: (context) {
                  return AlertDialog(
                    title: Text('Are you want to delete?'),
                    content: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                backgroundColor: AppColors.primary.withValues(alpha: 0.5),
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h)
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
                          ),
                        ),
                        SizedBox(width: 20.h,),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                backgroundColor: Colors.redAccent.withValues(alpha: 0.4),
                                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h)
                            ),
                            onPressed: () async {
                              await myServiceController.removeService(service.id!);
                              Navigator.pop(context);
                            } ,
                            child: Text('Yes', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),),
                          ),
                        ),
                      ],
                    ),
                  );
                })
                ;

              },
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: PrimaryButton(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditService(serviceModel: service),
                  ),
                );
              },
              text: 'Edit',
              height: 36.h,
              borderRadius: BorderRadius.circular(10.r),
              backgroundColor: AppColors.primary.withValues(alpha: 0.3),
              textStyle: TextStyle(color: Color(0xff3C0E77), fontSize: 14.sp),
            ),
          ),

          //TODO: Boost Functionality
          SizedBox(width: 12.w),

          if (myServiceController.selectedOption.value == 'Approved')
            Expanded(
              child: PrimaryButton(
                onTap: () async {
                  await boostController.fetchBoostPlan();

                  showModalBottomSheet(
                    backgroundColor: AppColors.surface,
                    isScrollControlled: true,
                    enableDrag: true,
                    useSafeArea: true,
                    elevation: 20,
                    // scrollControlDisabledMaxHeightRatio: 500.h,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10.r),
                        topRight: Radius.circular(10.r),
                      ),
                    ),
                    context: context,
                    builder: (BuildContext context) {
                      return SingleChildScrollView(
                        child: Container(
                          width: double.infinity,
                          height: 600.h,
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 24.h),
                              Text(
                                'Choose Your Boost Plan',
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 24.h),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Obx(() {
                                    if (boostController.boostPlanList.isEmpty) {
                                      return Center(
                                        child: Text('Currently No offer found'),
                                      );
                                    } else {
                                      return Column(
                                        children: [
                                          ...boostController.boostPlanList.map((
                                            boost,
                                          ) {
                                            return Column(
                                              children: [
                                                OfferPlan(
                                                  boost: boost,
                                                  serviceId: service.id!,
                                                ),
                                                SizedBox(height: 16.h),
                                              ],
                                            );
                                          }).toList(),
                                        ],
                                      );
                                    }
                                  }),
                                ),
                              ),
                              SizedBox(height: 30.h),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                text: 'Boost',
                height: 36.h,
                borderRadius: BorderRadius.circular(10.r),
                backgroundColor: AppColors.primary,
                textStyle: TextStyle(color: Colors.white, fontSize: 14.sp),
              ),
            ),
        ],
      ),
    ),
  );
}
