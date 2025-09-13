import 'package:flutter/material.dart';

import '../../../../core/app_export.dart';
import '../../../../widgets/custom_image_view.dart';
import '../model/support_option_model.dart';

class SupportOptionCardWidget extends StatelessWidget {
  final SupportOptionModel supportOption;
  final VoidCallback? onTap;

  const SupportOptionCardWidget({
    Key? key,
    required this.supportOption,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.white,
          borderRadius: BorderRadius.circular(12.h),
          boxShadow: [
            BoxShadow(
              color: appTheme.black.withAlpha(10),
              blurRadius: 8.h,
              offset: Offset(0, 2.h),
            ),
          ],
        ),
        padding: EdgeInsets.all(16.h),
        child: Row(
          children: [
            Container(
              height: 48.h,
              width: 48.h,
              decoration: BoxDecoration(
                color: supportOption.backgroundColor,
                borderRadius: BorderRadius.circular(12.h),
              ),
              child: Center(
                child: CustomImageView(
                  imagePath: supportOption.icon ?? '',
                  height: 24.h,
                  width: 24.h,
                ),
              ),
            ),
            SizedBox(width: 16.h),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    supportOption.title ?? '',
                    style: TextStyleHelper.instance.title16SemiBold.copyWith(
                      color: appTheme.colorFF1F2937,
                      height: 1.25,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    supportOption.subtitle ?? '',
                    style: TextStyleHelper.instance.body14Regular.copyWith(
                      color: appTheme.colorFF6B7280,
                      height: 1.36,
                    ),
                  ),
                ],
              ),
            ),
            CustomImageView(
              imagePath: ImageConstant.imgArrowrightBluegray300,
              height: 24.h,
              width: 24.h,
            ),
          ],
        ),
      ),
    );
  }
}
