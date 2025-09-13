import 'package:sufalamtech_s_application_2/src/support/chat/model/chat_message_model.dart';

List<ChatMessageModel> chats = [
  ChatMessageModel(
    message: "Hi, I can't find my hotel voucher.",
    time: '08:21 AM',
    isUserMessage: true,
  ),
  ChatMessageModel(
    message:
    "Hello! I'd be happy to help you with that. Could you please confirm your trip name or dates?",
    time: '08:22 AM',
    isUserMessage: false,
  ),
  ChatMessageModel(
    message: "Sure, it's for the Dubai Trip, July 22 to July 27.",
    time: '08:22 AM',
    isUserMessage: true,
  ),
  ChatMessageModel(
    message:
    "Thank you.\nPlease go to the Documents tab in your app. You'll see a file titled \"Hotel Voucher – Aloft Al Mina.pdf\"",
    time: '08:22 AM',
    isUserMessage: false,
  ),
  ChatMessageModel(
    message: "Got it! Found it now. Is there a way to download it?",
    time: '08:22 AM',
    isUserMessage: true,
  ),
  ChatMessageModel(
    message:
    "Yes! Just tap the download icon on the right side of the document card. It will save to your phone.",
    time: '08:22 AM',
    isUserMessage: false,
  ),
];
