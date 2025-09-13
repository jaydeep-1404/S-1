import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/model/activity_model.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import '../../../../core/services/app_session_service.dart';

class ActivityCardWidget extends StatelessWidget {
  final ServicesDataModel activity;

  ActivityCardWidget({
    Key? key,
    required this.activity,
  }) : super(key: key);
  final session = AppSessionService();

  void _navigateToTour() {
    if (session.userType.isCustomer) {
      NavigatorService.pushNamed(
        AppRoutes.tourDetailsViewCustomerPage,
        arguments: activity.tour,
      );
    } else if (session.userType.isAgent) {
      NavigatorService.pushNamed(
        AppRoutes.tourDetailsViewAgentPage,
        arguments: activity.tour,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310.h,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(10.h),
        // image: DecorationImage(
        //   image: AssetImage(ImageConstant.imgActivityBg2),
        //   fit: BoxFit.fitWidth,
        // ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _navigateToTour,
            child: _title(),
          ),
          Padding(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    /// REDIRECT TO TOUR DETAILS
                    if (session.userType.isCustomer){
                      NavigatorService.pushNamed(AppRoutes.tourDetailsViewCustomerPage, arguments: activity.tour);
                    }
                    if (session.userType.isAgent){
                      NavigatorService.pushNamed(AppRoutes.tourDetailsViewAgentPage, arguments: activity.tour);
                    }
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _dateTime(),
                        SizedBox(height: 12.h),
                        _location(),
                        SizedBox(height: 15.h),
                        DottedLine(),
                      ],
                    ),
                  ),
                ),
                _calenderButton(context)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _title() => Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 12.h),
    decoration: BoxDecoration(
      color: appTheme.colorFFFFD101,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(9.h),
        topRight: Radius.circular(9.h),
      ),
    ),
    child: Text(
      activity.tourName ?? "",
      style: TextStyleHelper.instance.title16Bold
          .copyWith(color: appTheme.colorFF3B0E79),
    ),
  );

  Widget _dateTime() => Row(
    children: [
      CustomImageView(
        imagePath: ImageConstant.img3,
      ),
      SizedBox(width: 12.h),
      Text(
        DateTimeHelper.isoToLocalDate(activity.tourDate.toString()),
        style: TextStyleHelper.instance.body14Regular,
      ),
      SizedBox(width: 8.h),
      Container(
        width: 4.h,
        height: 4.h,
        decoration: BoxDecoration(
          color: appTheme.colorFF4B5563,
          shape: BoxShape.circle,
        ),
      ),
      SizedBox(width: 8.h),
      Text(
        DateTimeHelper.isoToLocalHm(activity.tourDate.toString()),
        style: TextStyleHelper.instance.body14Regular,
      ),
    ],
  );

  Widget _location() => Row(
    children: [
      CustomImageView(imagePath: ImageConstant.img2),
      SizedBox(width: 12.h),
      Text(
        activity.pickUpLocation ?? "",
        style: TextStyleHelper.instance.body14Regular,
      ),
    ],
  );

  Widget _calenderButton(context) => GestureDetector(
    onTap: () async {
      await CalendarService.addEventIfNotExists(
        context: context,
        title: activity.tourName.toString(),
        startIso: activity.tourDate.toString(),
      );
    },
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 14),
      color: Colors.transparent,
      child: Center(
        child: Text(
          "add_to_calendar_lbl".tr(context),
          style: TextStyleHelper.instance.bodyTextRoboto.copyWith(
            color: appTheme.colorFF3B0E79,
            height: 1.21,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
