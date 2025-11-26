import 'package:evola/constants/app_colors.dart';
import 'package:evola/model/chat/chat_join_model.dart';
import 'package:evola/model/chat/conversion_list_model.dart';
import 'package:evola/utils/time_formatter.dart';
import 'package:evola/view/chat/chat_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatItem extends StatefulWidget {
  final ConversationListModel chats;

  const ChatItem({super.key, required this.chats});

  @override
  State<ChatItem> createState() => _ChatItemState();
}

class _ChatItemState extends State<ChatItem> {
  @override
  Widget build(BuildContext context) {
    final isSeen = widget.chats.lastMessage?.seen;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChatDetailsScreen(chats: widget.chats,),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 12.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26.r),
                child: Image.network(
                  widget.chats.chatWith?.photo ?? '',
                  width: 48.h,
                  height: 48.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 48.h,
                      height: 48.w,
                      decoration: BoxDecoration(
                        color: Colors.blue.withValues(alpha: 0.3),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: 30.h,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Container(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Text(
                            widget.chats.chatWith?.fullName ?? '',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          TimeFormatter.formatTimeCreatedAt(
                            widget.chats.lastMessage?.createdAt,
                          ),
                          style: TextStyle(
                            color: AppColors.hintText,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                    if (widget.chats.lastMessage?.service != null)
                      Row(
                        children: [
                          Text('Offer', style: TextStyle(color: isSeen ?? false ? AppColors.hintText : AppColors.text),),
                          // Text(
                          //   TimeFormatter.formatTimeCreatedAt(
                          //     widget.chats.lastMessage?.createdAt,
                          //   ),
                          // ),
                        ],
                      ),
                    if (widget.chats.lastMessage?.media != null)
                      Text(
                        'Image',
                        style: TextStyle(
                          color: isSeen ?? false ? AppColors.hintText : AppColors.text,
                          fontSize: 14.sp,
                        ),
                      ),
                    if (widget.chats.lastMessage != null)
                      Text(
                        widget.chats.lastMessage?.text ?? '',
                        style: TextStyle(
                          color: isSeen ?? false ? AppColors.hintText : AppColors.text,
                          fontSize: 14.sp,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
