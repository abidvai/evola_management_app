import 'package:evola/model/chat/chats_model.dart';
import 'package:evola/view/chat/widgets/text_item.dart';
import 'package:flutter/material.dart';

Widget TextView({required ChatsModel chat, required BuildContext context}) {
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
}