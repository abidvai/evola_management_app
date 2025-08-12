import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/chat/widgets/custom_offer_accept.dart';
import 'package:evola/view/chat/widgets/text_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen({super.key});

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  final _header = Container(
    width: double.infinity,
    padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 12.w),
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border(bottom: BorderSide(color: AppColors.border)),
    ),
    child: Column(
      children: [
        SafeArea(
          bottom: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              ClipRRect(
                borderRadius: BorderRadius.circular(26.r),
                child: Image.asset(
                  'assets/images/temp/user_3.jpg',
                  width: 48.h,
                  height: 48.h,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.border,
                ),
                child: Center(
                  child: Icon(
                    Icons.more_vert_rounded,
                    size: 18.w,
                    color: AppColors.text,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Danial S.',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          '2:00 am',
          style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
        ),
      ],
    ),
  );

  final _bottomBar = Container(
    width: double.infinity,
    padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.w, bottom: 24.w),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(24.r),
        topLeft: Radius.circular(24.r),
      ),
      color: AppColors.surface,
      boxShadow: [
        BoxShadow(
          blurRadius: 20.w,
          offset: Offset(0, -6.w),
          color: Color(0xff242424).withValues(alpha: 0.1),
        ),
      ],
    ),
    child: SafeArea(
      top: false,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type your message...',
                hintStyle: TextStyle(
                  color: AppColors.hintText,
                  fontSize: 14.sp,
                ),
                isDense: true,
                border: InputBorder.none,
                errorBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.border,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/gallery.svg',
                width: 20.w,
                height: 20.w,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [Color(0xff842AC8), Color(0xffB95DFF)],
              ),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/arrow_up_right.svg',
                width: 20.w,
                height: 20.w,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.surface,
        child: Column(
          children: [
            _header,
            Expanded(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 36.h),
                      TextItemWidget(
                        text:
                            'Hey Dnial, I need photographer for a wedding event, do you have time to discuss?',
                        myText: true,
                      ),
                      TextItemWidget(
                        text: 'Yes I\'m available!',
                        myText: false,
                      ),
                      TextItemWidget(
                        text:
                            'Okay then send me a custom offer but the price should be around under 1k',
                        myText: true,
                      ),
                      TextItemWidget(
                        text: 'Well I think i can send you a custom offer!',
                        myText: false,
                      ),
                      TextItemWidget(
                        text:
                            'Hey Dnial, I need photographer for a wedding event, do you have time to discuss?',
                        myText: true,
                      ),
                      TextItemWidget(
                        text: 'Yes I\'m available!',
                        myText: false,
                      ),
                      TextItemWidget(
                        text:
                            'Okay then send me a custom offer but the price should be around under 1k',
                        myText: true,
                      ),
                      TextItemWidget(
                        text: 'Well I think i can send you a custom offer!',
                        myText: false,
                      ),
                      CustomOfferAccept(),
                    ],
                  ),
                ),
              ),
            ),
            _bottomBar,
          ],
        ),
      ),
    );
  }
}
