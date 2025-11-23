import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/model/chat/conversion_list_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/chat/custom_offer.dart';
import 'package:evola/view/chat/model/sent_message_request.dart';
import 'package:evola/view/chat/widgets/custom_offer_accept.dart';
import 'package:evola/view/chat/widgets/custom_offer_withdraw.dart';
import 'package:evola/view/chat/widgets/text_item.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/full_screen_image_view.dart';

class ChatDetailsScreen extends StatefulWidget {
  final ConversationListModel chatsDetails;

  const ChatDetailsScreen({super.key, required this.chatsDetails});

  @override
  State<ChatDetailsScreen> createState() => _ChatDetailsScreenState();
}

class _ChatDetailsScreenState extends State<ChatDetailsScreen> {
  late ChatDetailsController chatDetailsController;
  ScrollController _scrollController = ScrollController();

  List<Uint8List> images = [];
  List<File> imageFiles = [];
  String _userType = 'Buyer';

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();

    chatDetailsController = Get.put(ChatDetailsController());
    chatDetailsController.getChats(widget.chatsDetails.id ?? 0);

    ever(chatDetailsController.messages, (_) {
      scrollToBottom();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollToBottom();
    });

    SharedPreferences.getInstance().then((localStorage) {
      setState(() {
        _userType = localStorage.getString('role') ?? 'Buyer';
      });
    });
  }

  late final _header = Container(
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
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              SizedBox(width: 100.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(26.r),
                child:
                    (widget.chatsDetails.chatWith?.photo != null &&
                        widget.chatsDetails.chatWith!.photo!.isNotEmpty)
                    ? Image.network(
                        widget.chatsDetails.chatWith!.photo!,
                        width: 48.h,
                        height: 48.h,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.person,
                            color: AppColors.primary,
                            size: 24.h,
                          );
                        },
                      )
                    : Icon(Icons.person, color: AppColors.primary, size: 26.h),
              ),
              // Container(
              //   width: 40.w,
              //   height: 40.w,
              //   decoration: BoxDecoration(
              //     shape: BoxShape.circle,
              //     color: AppColors.border,
              //   ),
              //   child: Center(
              //     child: Icon(
              //       Icons.more_vert_rounded,
              //       size: 18.w,
              //       color: AppColors.text,
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          widget.chatsDetails.chatWith?.fullName ?? '',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          TimeFormatter.formatTimeCreatedAt(
            widget.chatsDetails.chatWith?.lastLogin ?? DateTime.now(),
          ),
          style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
        ),
      ],
    ),
  );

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
            color: Color(0xff242424).withAlpha(25),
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
                            imageFiles.removeAt(index);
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
                                      color: Color(0xFF181818).withOpacity(.45),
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
                    controller: chatDetailsController.messageController,
                    // readOnly: imageFiles.isNotEmpty,
                    enabled: images.isEmpty,
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      hintStyle: TextStyle(
                        color: AppColors.hintText,
                        fontSize: 14.sp,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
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
                    setState(() {});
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

                if (_userType == 'Seller')
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) {
                            return CustomOfferScreen(
                              chatsDetails: widget.chatsDetails,
                            );
                          },
                        ),
                      );
                      // myRoutes.push(CustomRouts.customOffer);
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
                    final text = chatDetailsController.messageController.text
                        .trim();

                    /// Text Message
                    if (text.isNotEmpty) {
                      final data = SentMessageRequest(
                        type: 'chat.message',
                        receiver: widget.chatsDetails.chatWith?.id ?? 0,
                        text: chatDetailsController.messageController.text,
                        conversation: widget.chatsDetails.id ?? 0,
                        messageType: 'Text',
                      );

                      chatDetailsController.sentMessage(data);
                      scrollToBottom();

                      chatDetailsController.messageController.clear();
                      return;
                    }

                    /// Image Message
                    if (imageFiles.isNotEmpty) {
                      await chatDetailsController.sentImage(
                        widget.chatsDetails.id.toString(),
                        widget.chatsDetails.chatWith?.id.toString() ??
                            0.toString(),
                        'Media',
                        imageFiles,
                      );
                      setState(() {
                        images.clear();
                        imageFiles.clear();
                      });
                      return;
                    }
                  },
                  child: Container(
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
                color: Colors.white,
                child: Obx(() {
                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 10.h,
                    ),
                    itemCount: chatDetailsController.messages.length,
                    itemBuilder: (_, index) {
                      final chat = chatDetailsController.messages[index];

                      if (chat.messageType == MessageType.MEDIA) {
                        return Row(
                          mainAxisAlignment: chat.myText
                              ? MainAxisAlignment.end
                              : MainAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => FullScreenImageViewer(
                                      imageUrl: chat.media ?? '',
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                width: 170.w,
                                height: 150.h,
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        width: 164.w,
                                        height: 126.h,
                                        fit: BoxFit.cover,
                                        imageUrl: chat.media ?? '',
                                        placeholder: (context, url) =>
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Colors.grey.withValues(
                                                  alpha: 0.3,
                                                ),
                                              ),
                                            ),
                                        errorWidget: (context, url, error) =>
                                            Icon(Icons.error),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      if (chat.messageType == MessageType.OFFER) {
                        if (_userType == 'Buyer')
                          return CustomOfferAccept(
                            chatsModel: chat,
                            chatDetailsController: chatDetailsController,
                          );

                        if (_userType == 'Seller')
                          return CustomOfferWithdraw(
                            chatsModel: chat,
                            chatDetailsController: chatDetailsController,
                          );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: chat.myText
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                        children: [
                          if (!chat.myText)
                            Padding(
                              padding: const EdgeInsets.only(
                                right: 8.0,
                                bottom: 28,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child:
                                    (chat.sender?.photo != null &&
                                        chat.sender!.photo!.isNotEmpty)
                                    ? Image.network(
                                        chat.sender!.photo!,
                                        width: 32,
                                        height: 32,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Icon(Icons.person, size: 32),
                                      )
                                    : Icon(Icons.person, size: 32),
                              ),
                            ),
                          Expanded(
                            child: TextItemWidget(
                              text: chat.text ?? '',
                              myText: chat.myText,
                              time: chat.createdAt ?? DateTime.now(),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                }),
              ),
            ),
            _bottomBar(context),
          ],
        ),
      ),
    );
  }
}
