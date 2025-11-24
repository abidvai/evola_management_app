import 'package:evola/view/provider/boost/controller/boost_controller.dart';
import 'package:evola/view/provider/home/controller/my_service_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:path/path.dart';

import '../../../../constants/app_colors.dart';
import '../../../../utils/date_formatter.dart';
import '../../home/model/provider_service_model.dart';
import 'editable.dart';

Widget savedServiceContainer(
  ProviderServiceModel service,
  MyServiceController myServiceController,
  BuildContext context,
  BoostController boostController,
) {
  return Obx(() {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(5.w),
          decoration: BoxDecoration(
            border: Border.all(width: 1.5, color: AppColors.primary),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: FadeInImage.assetNetwork(
                  fit: BoxFit.cover,
                  width: 105.w,
                  height: 76.h,
                  placeholder: 'assets/images/logo.png',
                  image: service.coverPhoto ?? '',
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Container(
                  width: double.infinity,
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
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\$${service.price}',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            DateFormatter.formatDate(service.createdAt),
                            style: TextStyle(
                              color: AppColors.hintText,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (myServiceController.isEditable.value &&
            myServiceController.selectedServiceId.value == service.id)
          editable(myServiceController, service, context, boostController),
      ],
    );
  });
}
