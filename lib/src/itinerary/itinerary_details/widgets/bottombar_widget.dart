import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';

class BottomBarViewTimeline extends StatelessWidget {
  final VoidCallback onRateUsTap;
  final VoidCallback onFeedbackTap;

  const BottomBarViewTimeline({
    super.key,
    required this.onRateUsTap,
    required this.onFeedbackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.colorFFF5F5F5,
        border: Border(top: BorderSide(color: appTheme.blackCustom, width: 1.h)),
        boxShadow: [
          BoxShadow(
            color: appTheme.blackCustom.withAlpha(51),
            blurRadius: 20.h,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      padding: EdgeInsets.all(24.h),
      child: Row(
        children: [
          _buildActionButton(
            "rate_us_lbl".tr(context),
            appTheme.colorFFFBBF24,
            appTheme.blackCustom,
            onRateUsTap,
          ),
          SizedBox(width: 8.h),
          _buildActionButton(
            "feedback_lbl".tr(context),
            appTheme.colorFF581C87,
            appTheme.whiteCustom,
            onFeedbackTap,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String text, Color bgColor, Color textColor, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40.h,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(8.h),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyleHelper.instance.body14Medium.copyWith(color: textColor),
            ),
          ),
        ),
      ),
    );
  }
}
