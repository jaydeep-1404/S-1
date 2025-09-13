import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import '../../../widgets/custom_image_view.dart';

class WelcomeSrc extends StatelessWidget {
  const WelcomeSrc({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          CustomImageView(
            imagePath: ImageConstant.imgRectangle467,
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.fill,
          ),

          // Content Container
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Main Headline
                  Container(
                    constraints: BoxConstraints(maxWidth: 323.h),
                    child: Text(
                      "welcome_lbl".tr(context),
                      style: TextStyle(
                        fontSize: 38.fSize,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        color: appTheme.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 15.h),

                  // Get Started Button
                  GestureDetector(
                    onTap: () {
                      NavigatorService.pushNamedAndRemoveUntil(AppRoutes.authenticationSrc);
                    },
                    child: Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [appTheme.colorFF7600FD, appTheme.colorFF3C0E79],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8.h),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "get_started_lbl".tr(context),
                              style: TextStyleHelper.instance.title16Medium.copyWith(
                                color: appTheme.white,
                              ),
                            ),
                            CustomImageView(
                              imagePath: ImageConstant.imgChevronrightdouble,
                              height: 24.h,
                              width: 24.h,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}