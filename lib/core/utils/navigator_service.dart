import 'package:flutter/material.dart';

class NavigatorService {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void _closeKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    _closeKeyboard();
    return navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  static Future<dynamic> pushNamedAndRemoveUntil(String routeName, {Object? arguments}) {
    _closeKeyboard();
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(routeName, (route) => false, arguments: arguments);
  }

  static void goBack() {
    _closeKeyboard();
    navigatorKey.currentState?.pop();
  }

  static Future<dynamic> popAndPushNamed(String routeName, {dynamic arguments,}) async {
    _closeKeyboard();
    return navigatorKey.currentState?.popAndPushNamed(routeName, arguments: arguments);
  }
}
