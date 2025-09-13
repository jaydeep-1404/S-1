import 'package:flutter/material.dart';

class SupportOptionModel {
  String? id;
  String? title;
  String? subtitle;
  String? icon;
  Color? backgroundColor;
  String? type;

  SupportOptionModel({
    this.id,
    this.title,
    this.subtitle,
    this.icon,
    this.backgroundColor,
    this.type,
  }) {
    id = id ?? '';
    title = title ?? '';
    subtitle = subtitle ?? '';
    icon = icon ?? '';
    backgroundColor = backgroundColor ?? Colors.grey;
    type = type ?? '';
  }
}
