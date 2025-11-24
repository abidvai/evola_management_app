import 'package:evola/view/provider/boost/boost_payment.dart';
import 'package:evola/view/provider/boost/model/boost_list_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../widgets/primary_button.dart';


class OfferPlan extends StatelessWidget {
  final BoostPlanModel boost;
  final int serviceId;

  const OfferPlan({
    super.key, required this.boost, required this.serviceId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1.2.w, color: AppColors.primary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.ac_unit, size: 25.h, color: Colors.blue),
          SizedBox(height: 14.h),
          Text(
            boost.title,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5.h),
          Text(
            '\$${boost.price}',
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppColors.containerBgSecondary,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.timer_outlined,
                  size: 20.w,
                  color: AppColors.info.withValues(alpha: 0.5),
                ),
                SizedBox(width: 6.w),
                Text(
                  '${boost.duration} Days',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            '${boost.description} Plan',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.sp, color: AppColors.primary),
          ),
          SizedBox(height: 16.h),
          // OfferInfo(info: planInfo ?? ''),
          SizedBox(height: 12.h),
          PrimaryButton(text: 'Select Plan', onTap: (){
            print(boost.id);
            Navigator.push(context, MaterialPageRoute(builder: (_) => BoostPaymentSelect(planId: boost.id, serviceId: serviceId,)));
          }),
        ],
      ),
    );
  }
}



