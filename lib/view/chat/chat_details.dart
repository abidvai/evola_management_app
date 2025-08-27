import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/routes.dart';
import 'package:evola/view/chat/widgets/custom_offer_accept.dart';
import 'package:evola/view/chat/widgets/custom_offer_withdraw.dart';
import 'package:evola/view/chat/widgets/custom_order_confirm.dart';
import 'package:evola/view/chat/widgets/text_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:shared_preferences/shared_preferences.dart';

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

  List<Uint8List> images = [];
  List<File> imageFiles = [];

  String _userType = 'customer';

  @override
  void initState() {
    super.initState();

    SharedPreferences.getInstance().then((localStorage) {
      setState(() {
        _userType = localStorage.getString('selected_role')!;
      });
    });
  }

  Widget _bottomBar(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 20.w,
        bottom: 24.w,
        left: 20.w,
        right: 20.w,
      ),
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
        child: Column(
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 372),
              height: images.isEmpty ? 0 : .15.sh,
              width: double.infinity,
              margin: EdgeInsets.only(bottom: images.isEmpty ? 0 : 8.h),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: images.asMap().entries.map((entry) {
                    int index = entry.key;
                    final image = entry.value;

                    return LongPressDraggable<int>(
                      data: index,
                      feedback: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: AppColors.text),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image(
                            image: MemoryImage(image),
                            height: .15.sh + 12,
                          ),
                        ),
                      ),
                      childWhenDragging: Opacity(
                        opacity: 0.5,
                        child: Container(
                          padding: const EdgeInsets.only(right: 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image(
                              image: MemoryImage(image),
                              height: .15.sh,
                            ),
                          ),
                        ),
                      ),
                      child: DragTarget<int>(
                        onAcceptWithDetails: (details) {
                          setState(() {
                            final item = images.removeAt(details.data);
                            images.insert(index, item);
                          });
                        },
                        builder: (context, candidateData, rejectedData) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image(
                                    image: MemoryImage(image),
                                    height: .15.sh,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      images.removeAt(index);
                                    });
                                  },
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    margin: EdgeInsets.only(top: 6, right: 6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Color(
                                        0xFF181818,
                                      ).withValues(alpha: .45),
                                    ),
                                    child: Center(
                                      child: Transform(
                                        alignment: Alignment.center,
                                        transform: Matrix4.identity()
                                          ..rotateZ(pi / 4),
                                        child: Icon(
                                          Icons.add,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Row(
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
                if (_userType == 'provider')
                  GestureDetector(
                    onTap: () {
                      myRoutes.push(CustomRouts.customOffer);
                    },
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      margin: EdgeInsets.only(right: 8.w),
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/note.svg',
                          width: 20.w,
                          height: 20.w,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                GestureDetector(
                  onTap: () async {
                    final selectedImages = await utils.pickImageFromGallery(
                      context: context,
                    );
                    if (selectedImages == null) return;

                    imageFiles.addAll(selectedImages);

                    for (final item in selectedImages) {
                      final imageData = await item.readAsBytes();
                      images.add(imageData);
                    }
                    setState(() {
                      images;
                      imageFiles;
                    });
                  },
                  child: Container(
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
          ],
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
                      if (_userType == 'customer')
                      CustomOfferAccept(),
                      if (_userType == 'provider')
                      CustomOfferWithdraw(),
                      TextItemWidget(
                        text: 'I will accept the offer soon.',
                        myText: true,
                      ),
                      CustomOrderConfirm(),
                    ],
                  ),
                ),
              ),
            ),
            _bottomBar(context),
          ],
        ),
      ),
    );
  }
}
