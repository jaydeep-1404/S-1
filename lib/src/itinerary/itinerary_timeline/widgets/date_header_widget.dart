import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import '../../../../core/app_export.dart';
import '../../../../core/services/app_session_service.dart';

class DateHeaderWidget extends StatelessWidget {
  final String dateText;
  final AppSessionService session;

  DateHeaderWidget({
    Key? key,
    required this.dateText,
    required this.session,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.h,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.315, -0.949),
          end: Alignment(-0.315, 0.949),
          colors: session.userType.isCustomer ? [appTheme.colorFFFFD101, appTheme.colorFFFFD101] : [appTheme.colorFF3C0E79, appTheme.colorFF7600FD],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 7.h, left: 16.h),
        child: Text(
          dateText.toUpperCase(),
          style: TextStyleHelper.instance.body14MediumRoboto
              .copyWith(color: session.userType.isCustomer ? appTheme.blackCustom : appTheme.white, height: 1.21),
        ),
      ),
    );
  }
}
