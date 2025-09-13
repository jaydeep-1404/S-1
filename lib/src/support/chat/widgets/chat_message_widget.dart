import 'package:flutter/material.dart';
import '../../../../core/app_export.dart';
import '../model/chat_message_model.dart';

class ChatMessageWidget extends StatelessWidget {
  final ChatMessageModel chatMessage;

  const ChatMessageWidget({
    Key? key,
    required this.chatMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isUser = chatMessage.isUserMessage ?? false;

    return Row(
      mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),
          child: Column(
            crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 12.h),
                decoration: BoxDecoration(
                  gradient: isUser
                      ? const LinearGradient(
                    begin: Alignment(0.0, -1.0),
                    end: Alignment(0.0, 1.0),
                    colors: [Color(0xFF3C0E79), Color(0xFF7600FD)],
                  )
                      : null,
                  color: isUser ? null : appTheme.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.h),
                    topRight: Radius.circular(24.h),
                    bottomLeft: Radius.circular(isUser ? 24.h : 4.h),
                    bottomRight: Radius.circular(isUser ? 4.h : 24.h),
                  ),
                ),
                child: Text(
                  chatMessage.message ?? '',
                  style: TextStyle(
                    fontSize: 14.fSize,
                    color: isUser ? appTheme.white : appTheme.colorFF1F2937,
                    height: 1.4,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                chatMessage.time ?? '',
                style: TextStyle(
                  fontSize: 12.fSize,
                  color: appTheme.gray400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
