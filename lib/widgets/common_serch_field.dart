import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'custom_image_view.dart';

class AppBarSearchWidget extends StatelessWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final Color? backgroundColor;
  final double height;

  const AppBarSearchWidget({
    Key? key,
    required this.hintText,
    this.onChanged,
    this.controller,
    this.backgroundColor,
    this.height = 40.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? appTheme.colorFF3B0E79,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          CustomImageView(
            imagePath: ImageConstant.imgMaterialsymbolssearch,
            height: 20.h,
            width: 20.h,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              style: TextStyle(
                color: appTheme.white,
                fontSize: 16,
              ),
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: appTheme.whiteCustom,
                  fontSize: 15,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.only(bottom: 7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
