import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/dummy_data/chat.dart';
import '../model/live_chat_support_model.dart';
import '../model/chat_message_model.dart';

class ChatProvider extends ChangeNotifier {
  LiveChatSupportModel chatModel = LiveChatSupportModel();
  TextEditingController messageCtrl = TextEditingController();
  List<ChatMessageModel> messages = [];
  bool isLoading = false;

  ChatProvider();

  Future<void> loadMessages() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 1));

    messages = chats;
    isLoading = false;
    notifyListeners();
  }

  void sendMessage() {
    if (messageCtrl.text.trim().isNotEmpty) {
      String message = messageCtrl.text.trim();
      messages.add(
        ChatMessageModel(
          message: message,
          time: _getCurrentTime(),
          isUserMessage: true,
        ),
      );
      messageCtrl.clear();
      notifyListeners();
    }
  }

  void attachFile() {
    print('Opening file attachment options');
  }

  String _getCurrentTime() {
    DateTime now = DateTime.now();
    String period = now.hour >= 12 ? 'PM' : 'AM';
    int hour = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
    String minute = now.minute.toString().padLeft(2, '0');
    return '$hour:$minute $period';
  }
}
