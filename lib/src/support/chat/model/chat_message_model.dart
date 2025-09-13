
class ChatMessageModel {
  ChatMessageModel({
    this.message,
    this.time,
    this.isUserMessage,
  }) {
    message = message ?? "";
    time = time ?? "";
    isUserMessage = isUserMessage ?? false;
  }

  String? message;
  String? time;
  bool? isUserMessage;
}
