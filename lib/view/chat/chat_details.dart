import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/chat/chat_join_model.dart';
import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/model/chat/conversion_list_model.dart';
import 'package:evola/routes.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/chat/custom_offer.dart';
import 'package:evola/view/chat/model/sent_message_request.dart';
import 'package:evola/view/chat/widgets/custom_offer_accept.dart';
import 'package:evola/view/chat/widgets/custom_offer_withdraw.dart';
import 'package:evola/view/chat/widgets/media_view.dart';
import 'package:evola/view/chat/widgets/text_view.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:evola/view/service/model/view_seller_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:evola/utils.dart' as utils;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatDetailsScreen extends StatefulWidget {
  final ConversationListModel? chats;
  final ViewSellerDetailsModel? sellerDetailsModel;
  final int? conversationId;

  const ChatDetailsScreen({
    super.key,
    this.sellerDetailsModel,
    this.conversationId,
    this.chats,
  });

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

    /// If sellerDetailsModel exists, attempt to initiate chat
    if (widget.sellerDetailsModel != null) {
      chatDetailsController.chatFirstTime(widget.sellerDetailsModel!.userId!);
    }

    if(widget.chats?.id != null){
      chatDetailsController.getChats(widget.chats!.id!);

    }

    /// Listen to updates in chatJoinData and load chat messages
    ever(chatDetailsController.chatJoinData, (_) {
    //     final conversationId = widget.chats?.id ?? data.conversation;
        chatDetailsController.getChats(widget.chats?.id ?? chatDetailsController.chatJoinData.value!.conversation);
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

              /// --------------------------------------- Profile Name -------------------------------------------- ///
              ///
              ClipRRect(
                borderRadius: BorderRadius.circular(26.r),
                child:
                    (widget.sellerDetailsModel?.photo != null &&
                        widget.sellerDetailsModel!.photo!.isNotEmpty)
                    ? Image.network(
                        widget.sellerDetailsModel!.photo!,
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
                    : widget.chats?.chatWith?.photo != null
                    ? Image.network(
                        widget.chats!.chatWith!.photo!,
                        width: 48.w,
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
                    : Container(
                      // margin: EdgeInsets.only(left: 1.w),
                        padding: EdgeInsets.all(12.w),
                        width: 50.w,
                        height: 55.h,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle
                        ),
                        child: SvgPicture.asset(
                          'assets/icons/profile/account.svg',
                          height: 45.h,
                          width: 48.w,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),

              /// Extra item widget
              ///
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

        /// --------------------------------------- Profile Name -------------------------------------------- ///
        ///
        Text(
          widget.sellerDetailsModel?.fullName ??
              widget.chats?.chatWith?.fullName ??
              '',
          style: TextStyle(
            color: AppColors.text,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        // Text(
        //   TimeFormatter.formatTimeCreatedAt(
        //     widget.chatsDetails.chatWith?.lastLogin ?? DateTime.now(),
        //   ),
        //   style: TextStyle(color: AppColors.hintText, fontSize: 12.sp),
        // ),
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
                              chats: widget.chats,
                            );
                          },
                        ),
                      );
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
                        receiver: widget.chats?.chatWith?.id ??
                            chatDetailsController.chatJoinData.value!.receiver ,
                        text: chatDetailsController.messageController.text,
                        conversation: widget.chats?.id ??  chatDetailsController
                            .chatJoinData
                            .value!
                            .conversation,
                        messageType: 'Text',
                      );

                      ever(chatDetailsController.chatJoinData, (_) async {
                        final newConversationId = chatDetailsController.chatJoinData.value?.conversation;

                        chatDetailsController.getChats(widget.chats?.id ?? newConversationId!);

                      });

                      chatDetailsController.sentMessage(data);
                      scrollToBottom();

                      chatDetailsController.messageController.clear();
                      return;
                    }

                    /// Image Message
                    if (imageFiles.isNotEmpty) {
                      await chatDetailsController.sentImage(
                          widget.chats?.id.toString() ?? chatDetailsController.chatJoinData.value!.conversation
                            .toString(),
                        widget.chats?.chatWith?.id.toString() ?? chatDetailsController.chatJoinData.value!.receiver
                            .toString(),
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
                  if (chatDetailsController.isLoading.value) {
                    return Center(child: CircularProgressIndicator());
                  } else if (chatDetailsController.messages.isEmpty) {
                    return Center(
                      child: Text(
                        'Say hi to start a conversation',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                    ),
                    itemCount: chatDetailsController.messages.length,
                    itemBuilder: (_, index) {
                      final chat = chatDetailsController.messages[index];

                      if (chat.messageType == MessageType.MEDIA) {
                        return MediaView(chat: chat, context: context);
                      }

                      /// Offer View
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

                      /// Text View
                      return TextView(chat: chat, context: context);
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
