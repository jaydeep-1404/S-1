import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/widgets/date_header_widget.dart';
import 'package:timelines_plus/timelines_plus.dart';
import '../../../../core/app_export.dart';
import '../../../../core/enums/common_enums.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../../core/services/app_session_service.dart';

class TripTimeline extends StatelessWidget {
  final List<TourItem?> events;
  final void Function(TourItem event) onIndicatorTap;
  final AppSessionService session;

  const TripTimeline({
    super.key,
    required this.events,
    required this.onIndicatorTap,
    required this.session,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: session.userType.isAgent ? 0 : 16),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        final bool showDateHeader = event?.tourDate != null && (index == 0 || event?.tourDate != events[index - 1]?.tourDate);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showDateHeader)
              GestureDetector(
                onTap: () => onIndicatorTap(event!),
                child: DateHeaderWidget(
                    session: session,
                    dateText: DateTimeHelper().formatDateWithDay(event?.tourDate.toString()).toUpperCase()
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 60,
                    child: Center(
                      child: GestureDetector(
                        onTap: () => onIndicatorTap(event!),
                        child: _buildTimePill(event?.pickUpTime.toString() ?? ""),
                      ),
                    ),
                  ),

                  Expanded(
                    child: TimelineTile(
                      nodeAlign: TimelineNodeAlign.start,
                      node: TimelineNode(
                        indicator: GestureDetector(
                          onTap: () => onIndicatorTap(event!),
                          child: _buildIndicator(event?.event ?? "", appTheme.colorFF2C3E50),
                        ),
                        startConnector: index == 0 ? null : SolidLineConnector(color: appTheme.greyCustom),
                        endConnector: index == events.length - 1 ? null : SolidLineConnector(color: appTheme.greyCustom),
                      ),
                      contents: GestureDetector(
                        onTap: () => onIndicatorTap(event!),
                        child: Container(
                          width: double.infinity,
                          color: Colors.transparent,
                          child: _buildMessageCard(
                            event?.tour?.name ?? "",
                            event?.pickUpLocation?.name ?? "",
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildIndicator(String eventType, Color bgColor) {
    final tourType = TourType.fromValue("sightseeing");

    String? imagePath;
    if (session.userType.isCustomer){
      switch (tourType) {
        case TourType.hotel:
          imagePath = ImageConstant.img_tour_event_hotel_checkIn_customer;
          break;
        case TourType.transport:
          imagePath = ImageConstant.img_tour_event_travel_customer;
          break;
        case TourType.sightseeing:
          imagePath = ImageConstant.imgCar01;
          break;
        case null:
          throw UnimplementedError();
      }
    }

    if (session.userType.isAgent){
      switch (tourType) {
        case TourType.hotel:
          imagePath = ImageConstant.img_tour_event_hotel_checkIn_customer;
          break;
        case TourType.transport:
          imagePath = ImageConstant.img_tour_event_travel_customer;
          break;
        case TourType.sightseeing:
          imagePath = ImageConstant.imgCar01;
          break;
        case null:
          throw UnimplementedError();
      }
    }

    return Container(
      height: 32.h,
      width: 32.h,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: imagePath,
        ),
      ),
    );
  }

  Widget _buildTimePill(String time) => time.isNotEmpty
      ? Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    child: Text(
      // DateTimeHelper.formatPlainTime(time),
      time.split(":").sublist(0, 2).join(":"),
      style: TextStyleHelper.instance.body14MediumRoboto.copyWith(color: appTheme.colorFF747688),
    ),
  ) : const SizedBox.shrink();

  Widget _buildMessageCard(String title, String desc) => Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(color: appTheme.colorFF2C3E50),
        ),
        if (desc.isNotEmpty) ...[
          SizedBox(height: 1.h),
          Text(
            desc,
            style: TextStyleHelper.instance.body14RegularRoboto.copyWith(color: appTheme.colorFF747688, height: 1.29),
          ),
        ],
      ],
    ),
  );
}


