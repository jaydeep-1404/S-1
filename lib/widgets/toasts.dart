import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import '../core/enums/common_enums.dart';
import '../theme/theme_helper.dart'; // Ensure this import path is correct.

void callNetworkToast(String message, NetworkToastType type) {
  Color backgroundColor;
  Icon icon;
  ToastificationType toastType;

  switch (type) {
    case NetworkToastType.internetLost:
      backgroundColor = appTheme.redCustom;
      icon = Icon(Icons.wifi_off, color: appTheme.whiteCustom);
      toastType = ToastificationType.error;
      break;
    case NetworkToastType.reconnected:
      backgroundColor = appTheme.greenCustom;
      icon = Icon(Icons.wifi, color: appTheme.whiteCustom);
      toastType = ToastificationType.success;
      break;
    case NetworkToastType.warning:
      backgroundColor = appTheme.colorFFF59E0B;
      icon = Icon(Icons.warning_amber_rounded, color: appTheme.blackCustom);
      toastType = ToastificationType.warning;
      break;
    case NetworkToastType.success:
      backgroundColor = appTheme.greenCustom;
      icon = Icon(Icons.check_circle, color: appTheme.whiteCustom);
      toastType = ToastificationType.success;
      break;
  }

  toastification.show(
    type: toastType,
    autoCloseDuration: const Duration(seconds: 3),
    alignment: Alignment.bottomCenter,
    backgroundColor: backgroundColor,
    borderSide: BorderSide(color: backgroundColor),
    primaryColor: backgroundColor,
    showProgressBar: false,
    icon: icon,
    title: Text(
      message,
      maxLines: 2,
      style: TextStyle(color: appTheme.whiteCustom),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
  );
}


bool _isToastShown = false;

void callToast(String? message,
    {ToastificationType state = ToastificationType.success}) {

  if (!_isToastShown) {
    _isToastShown = true;
    if (state == ToastificationType.info) {
      toastification.show(
        type: state,
        autoCloseDuration: const Duration(seconds: 3),
        alignment: Alignment.bottomCenter,
        showProgressBar: false,
        backgroundColor: appTheme.colorFFF59E0B,
        borderSide: BorderSide(
          color: appTheme.colorFFF59E0B,
        ),
        primaryColor: appTheme.colorFFF59E0B,
        icon: Icon(
          Icons.info_outline,
          color: appTheme.grey700,
        ),
        title: Text(
          message ?? '',
          maxLines: 2,
        ),
      );
    } else {
      toastification.show(
        type: state,
        autoCloseDuration: const Duration(seconds: 3),
        alignment: Alignment.bottomCenter,
        style: ToastificationStyle.fillColored,
        showProgressBar: false,
        showIcon: true,
        title: Text(
          message ?? '',
          maxLines: 2,
        ),
      );
    }
    Future.delayed(Duration(seconds: 2), () {
      _isToastShown = false;
    });
  }
}



void callToastApiMsg(String? message,
    {ToastificationType state = ToastificationType.success}) {

  final cleanedMessage = message
      ?.replaceFirst(RegExp(r'^Exception:\s*'), '')
      .trim() ?? '';

  if (cleanedMessage.isNotEmpty){
    if (state == ToastificationType.info) {
      toastification.show(
        type: state,
        autoCloseDuration: const Duration(seconds: 3),
        alignment: Alignment.bottomCenter,
        showProgressBar: false,
        backgroundColor: appTheme.colorFFF59E0B,
        borderSide: BorderSide(
          color: appTheme.colorFFF59E0B,
        ),
        primaryColor: appTheme.colorFFF59E0B,
        icon: Icon(
          Icons.info_outline,
          color: appTheme.grey700,
        ),
        title: Text(
          cleanedMessage,
          maxLines: 2,
        ),
      );
    } else {
      toastification.show(
        type: state,
        autoCloseDuration: const Duration(seconds: 3),
        alignment: Alignment.bottomCenter,
        style: ToastificationStyle.fillColored,
        showProgressBar: false,
        showIcon: true,
        title: Text(
          cleanedMessage,
          maxLines: 2,
        ),
      );
    }
  }
}
