import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';

class GreetingAndWeatherSectionAgent extends StatelessWidget {
  final String userName;
  final String temperature;
  final String location;
  // final String weatherIconPath;

  const GreetingAndWeatherSectionAgent({
    required this.userName,
    required this.temperature,
    required this.location,
    // required this.weatherIconPath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      margin: EdgeInsets.only(top: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (userName.isNotEmpty)
                  Text(
                    "Hello $userName",
                    style: TextStyleHelper.instance.body16SemiBold.copyWith(
                      color: appTheme.whiteCustom,
                      fontSize: 18,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                Row(
                  children: [
                    Text(
                      location,
                      style: TextStyleHelper.instance.body14Regular.copyWith(
                        color: appTheme.whiteCustom,
                      ),
                    ),
                    SizedBox(width: 8.h),
                    Text(
                      temperature,
                      style: TextStyleHelper.instance.title16SemiBold,
                    ),
                    // SizedBox(width: 4.h),
                    // CustomImageView(
                    //   imagePath: weatherIconPath,
                    //   height: 20.h,
                    //   width: 20.h,
                    // ),
                  ],
                ),
              ],
            ),
          ),
          CustomImageView(
            imagePath: ImageConstant.imgBell01,
            height: 24.h,
            width: 24.h,
            onTap: () {
              NavigatorService.pushNamed(AppRoutes.notificationsSrc);
            },
          ),
        ],
      ),
    );
  }
}

class GreetingAndWeatherSectionCustomer extends StatelessWidget {
  final String greeting;
  final String userName;
  final String temperature;
  final String location;
  // final String weatherIconPath;

  const GreetingAndWeatherSectionCustomer({
    required this.greeting,
    required this.userName,
    required this.temperature,
    required this.location,
    // required this.weatherIconPath,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      margin: EdgeInsets.only(top: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Left Side (Greeting + Name)
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: TextStyleHelper.instance.title18SemiBold,
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  userName,
                  style: TextStyleHelper.instance.body14Regular.copyWith(
                    color: appTheme.whiteCustom,
                  ),
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          SizedBox(width: 12.h),

          /// Right Side (Weather Info)
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        temperature,
                        style: TextStyleHelper.instance.title16SemiBold,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // SizedBox(width: 4.h),
                    // CustomImageView(
                    //   imagePath: weatherIconPath,
                    //   height: 20.h,
                    //   width: 20.h,
                    // ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  location,
                  style: TextStyleHelper.instance.body14Regular.copyWith(
                    color: appTheme.whiteCustom,
                  ),
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}