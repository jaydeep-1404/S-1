
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/model/past_trips_model.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/provider/itinerary_detail_provider.dart';
import '../../../../core/app_export.dart';
import '../../../../core/services/app_session_service.dart';
import '../../../../widgets/custom_image_view.dart';

class TripCardWidget extends StatelessWidget {
  final PackagesListModel item;
  final session = AppSessionService();

  TripCardWidget({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<TripDetailProvider>(context, listen: false).setId(item.id);
        NavigatorService.pushNamed(AppRoutes.timelineSrc);
      },
      child: Container(
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          color: appTheme.white,
          borderRadius: BorderRadius.circular(16.h),
          boxShadow: [
            BoxShadow(
              color: appTheme.black.withAlpha(20),
              blurRadius: 8.h,
              offset: Offset(0, 2.h),
            ),
          ],
        ),
        child: Column(
          children: [
            if (session.userType.isAgent) ...[
              // ---- Header: Reference, Name, Phone/Agent ----
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.img_profile_placeholder,
                    height: 44.h,
                    width: 44.h,
                    radius: BorderRadius.circular(22.h),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Reference No
                        Text(
                          (item.referenceNo.isNotEmpty) ? '#${item.referenceNo}' : '',
                          style: TextStyleHelper.instance.title16Medium.copyWith(
                            color: appTheme.colorFF581C87,
                            fontSize: 14,
                          ),
                          maxLines: 2,
                          softWrap: true,
                        ),
                        SizedBox(height: 4.h),

                        /// Name + Phone/Agent
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 1.8.toInt(),
                              child: Text(
                                (item.customerName.isNotEmpty) ? item.customerName : '',
                                style: TextStyleHelper.instance.title16Bold.copyWith(
                                  color: appTheme.colorFF1F2937,
                                  fontSize: 16,
                                ),
                                maxLines: 2,
                                softWrap: true,
                              ),
                            ),
                            SizedBox(width: 5),
                            Flexible(
                              flex: 1,
                              child: Text(
                                session.userType.isAgent
                                    ? (item.customerPhone.isNotEmpty ? item.customerPhone : '')
                                    : (item.agentNumber.isNotEmpty ? item.agentNumber : ''),
                                style: TextStyleHelper.instance.title16Regular.copyWith(
                                  color: appTheme.colorFF581C87,
                                  fontSize: 12,
                                ),
                                maxLines: 2,
                                softWrap: true,
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Divider(
                color: appTheme.colorFF90A4AE,
                thickness: 0.2,
                height: 16,
              ),
              SizedBox(height: 5),
            ],

            // ---- Trip Details ----
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomImageView(
                  imagePath: item.image?.fileUrl,
                  height: 100.h,
                  width: 96.h,
                  fit: BoxFit.cover,
                  radius: BorderRadius.circular(8.h),
                ),
                SizedBox(width: 12.h),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Trip Name
                      Text(
                        item.name,
                        style: TextStyleHelper.instance.title16Medium.copyWith(
                          color: appTheme.colorFF1F2937,
                          height: 1.25,
                        ),
                        maxLines: 2,
                        softWrap: true,
                      ),
                      SizedBox(height: 8.h),

                      /// Date Range
                      Text(() {
                          final start = item.startDate?.toString();
                          final end = item.endDate?.toString();

                          final startStr = DateTimeHelper.isoToShortDateWithDay(start);
                          final endStr = DateTimeHelper.isoToShortDateWithDay(end);

                          if (startStr.isEmpty && endStr.isEmpty) return '';
                          if (startStr.isNotEmpty && endStr.isEmpty) return startStr;
                          if (startStr.isEmpty && endStr.isNotEmpty) return endStr;

                          final days = DateTimeHelper.getDaysDifference(start, end);
                          final daysText = days > 0 ? ' ($days ${days == 1 ? "day" : "days"})' : '';

                          return '$startStr - $endStr$daysText';
                        }(),
                        style: TextStyleHelper.instance.body14.copyWith(
                          color: appTheme.colorFF6B7280,
                        ),
                        maxLines: 2,
                        softWrap: true,
                      ),
                      SizedBox(height: 12.h),

                      /// Ends in / Ended
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.imgHourglass01,
                            height: 14.h,
                            width: 14.h,
                          ),
                          SizedBox(width: 8.h),
                          Expanded(
                            child: Text(
                              (() {
                                final end = item.endDate?.toString();
                                if (end == null || end.isEmpty) return '';

                                final daysLeft = DateTimeHelper.getDaysDifference(
                                  DateTime.now().toIso8601String(),
                                  end,
                                );

                                if (daysLeft <= 0) return 'Ended';
                                return 'Ends in $daysLeft ${daysLeft == 1 ? "day" : "days"}';
                              })(),
                              style: TextStyleHelper.instance.body12.copyWith(
                                color: appTheme.colorFF6B7280,
                              ),
                              maxLines: 2,
                              softWrap: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InitialCircle extends StatelessWidget {
  final String text;

  const InitialCircle({
    Key? key,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: appTheme.colorFF3C0E79,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        (text.isNotEmpty ? text[0] : '').toUpperCase(),
        style: TextStyle(
          color: appTheme.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}