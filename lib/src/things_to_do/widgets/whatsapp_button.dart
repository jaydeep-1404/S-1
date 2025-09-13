
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import '../../../core/utils/image_constant.dart';
import '../../../theme/text_style_helper.dart';
import '../../../theme/theme_helper.dart';
import '../../../widgets/custom_image_view.dart';

class CustomGreenButton extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final VoidCallback? onTap;

  const CustomGreenButton({
    super.key,
    this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [appTheme.colorFF57D163, appTheme.colorFF23B33A],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: ImageConstant.img_whatsapp_white_icon,
              height: 20,
              width: 20,
            ),
            const SizedBox(width: 12),
            Text(
              title ?? "",
              style: TextStyleHelper.instance.body14Regular.copyWith(
                color: appTheme.whiteCustom,
                fontWeight: FontWeight.bold,
                fontSize: 16.fSize,
              ),
            )
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   mainAxisSize: MainAxisSize.min,
            //   children: [
            //     Text(
            //       title ?? "",
            //       style: TextStyleHelper.instance.body14Regular.copyWith(
            //         color: appTheme.whiteCustom,
            //       ),
            //     ),
            //     const SizedBox(height: 2),
            //     Text(
            //       subtitle?.toUpperCase() ?? "",
            //       style: TextStyleHelper.instance.body14Regular.copyWith(
            //         fontSize: 15,
            //         color: appTheme.whiteCustom,
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}

Widget CustomGreenButtonShimmer({double height = 50}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
    ),
    child: Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}