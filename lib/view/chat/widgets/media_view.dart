
import 'package:cached_network_image/cached_network_image.dart';
import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/view/provider/message/controller/chat_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/full_screen_image_view.dart';

Widget MediaView({required BuildContext context, required ChatsModel chat}) {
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