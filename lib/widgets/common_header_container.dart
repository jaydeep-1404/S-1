import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';

class HeaderContainer extends StatelessWidget {
  final Widget? child;

  const HeaderContainer({Key? key, this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 244.h,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            appTheme.colorFF7600FD,
            appTheme.colorFF3C0E79,
          ],
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24.h),
        ),
      ),
      child: child,
    );
  }
}
