import 'package:flutter/material.dart';
// import 'package:freshchat_sdk/freshchat_sdk.dart';
// import 'package:freshchat_sdk/freshchat_user.dart';
// import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';

class FreshChatService {
  FreshChatService._privateConstructor();

  static final FreshChatService instance = FreshChatService._privateConstructor();

  final ValueNotifier<int> unreadCountNotifier = ValueNotifier<int>(0);

  Future<void> initialize() async {
    // Freshchat.init(
    //   FreshChatConsts.appId,
    //   FreshChatConsts.appKey,
    //   FreshChatConsts.chatDomain,
    // );
    _setupUnreadCountListener();
  }

  void _setupUnreadCountListener() {
    // Freshchat.onMessageCountUpdate.listen((event) async {
    //   final countMap = await Freshchat.getUnreadCountAsync;
    //   unreadCountNotifier.value = countMap["count"] ?? 0;
    // });
  }

  Future<void> identifyUser({
    required String externalId,
    String? restoreId,
    String? firstName,
    String? email,
  }) async {
    // Freshchat.identifyUser(externalId: externalId, restoreId: restoreId);
    // FreshchatUser user = FreshchatUser(externalId, restoreId)
    //   ..setFirstName(firstName ?? '')
    //   ..setEmail(email ?? '');
    // Freshchat.setUser(user);
  }

  Future<void> showConversations({externalId, firstName, email}) async {
    await FreshChatService.instance.identifyUser(
      externalId: externalId ?? "",
      firstName: firstName ?? "",
      email: email ?? "",
    );
    // Freshchat.showConversations();
  }

  Future<void> showFAQs() async {
    // Freshchat.showFAQ();
  }

  Future<void> resetUser() async {
    // Freshchat.resetUser();
    // unreadCountNotifier.value = 0;
  }

  // Future<int> getUnreadCount() async {
  //   // final countMap = await Freshchat.getUnreadCountAsync;
  //   // return countMap["count"] ?? 0;
  // }
}
