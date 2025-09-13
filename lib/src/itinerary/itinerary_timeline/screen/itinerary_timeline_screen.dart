
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/widgets/timeline_schemers.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import '../../../../core/app_export.dart';
import '../../../../core/services/date_time_helper.dart';
import '../../../../core/services/share_service.dart';
import '../../../../widgets/custom_image_view.dart';
import '../provider/itinerary_detail_provider.dart';
import '../widgets/timeline_event_widget.dart';

class TimeLineSrc extends StatefulWidget {
  const TimeLineSrc({Key? key}) : super(key: key);

  @override
  State<TimeLineSrc> createState() => _TimeLineSrcState();
}

class _TimeLineSrcState extends State<TimeLineSrc> {
  final session = AppSessionService();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<TripDetailProvider>(context, listen: false).initialize();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.white,
      appBar: PreferredSize(
        preferredSize: session.userType.isAgent ? Size.fromHeight(kToolbarHeight + 160.h) : Size.fromHeight(kToolbarHeight + 80.h),
        child: Consumer<TripDetailProvider>(
          builder: (context, provider, child) {
            return RefreshIndicator(
              onRefresh: () async => Provider.of<TripDetailProvider>(context, listen: false).initialize(),
              child: ListView(
                children: [
                  AppBar(
                    surfaceTintColor: appTheme.transparentCustom,
                    toolbarHeight: 40,
                    leading: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: BackButtonWidget(
                        onTap: () => NavigatorService.goBack(),
                      ),
                    ),
                    actions: [
                      GestureDetector(
                        onTap: () async {
                          if (provider.tripDetails != null){
                            await MsgFormatAndSendService.sharePackageToursForAgent(package: provider.tripDetails!);
                          }
                        },
                        child: CustomImageView(
                          imagePath: ImageConstant.imgShare01,
                          height: 24.h,
                          width: 24.h,
                        ),
                      ),
                      SizedBox(width: 16.h),
                      // GestureDetector(
                      //   onTap: () {},
                      //   child: CustomImageView(
                      //     imagePath: ImageConstant.imgDotsvertical,
                      //     height: 24.h,
                      //     width: 24.h,
                      //   ),
                      // ),
                      // SizedBox(width: 10.h),
                    ],
                  ),
                  _buildTimeLineTopForAgent(provider),
                  _buildTripHeader(provider),
                ],
              ),
            );
          },
        ),
      ),
      body: Consumer<TripDetailProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return TripTimelineSkeleton();
          }

          final events = provider.tripDetails?.tour ?? [];

          if (events.isEmpty) {
            return RefreshIndicator(
              onRefresh: () async => Provider.of<TripDetailProvider>(context, listen: false).initialize(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 40.h,
                            color: appTheme.colorFF2C3E50,
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "No Tour Events",
                            style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                              color: appTheme.colorFF2C3E50,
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

          return TripTimeline(
              events: provider.tripDetails?.tour ?? [],
              session: session,
              onIndicatorTap: (event) {
                if (session.userType.isCustomer){
                  NavigatorService.pushNamed(AppRoutes.tourDetailsViewCustomerPage, arguments: event);
                }
                if (session.userType.isAgent){
                  NavigatorService.pushNamed(AppRoutes.tourDetailsViewAgentPage, arguments: event);
                }
              },
            );
        },
      ),
    );
  }

  Widget _buildTripHeader(TripDetailProvider provider) {
    final trip = provider.tripDetails;
    if (provider.isLoading) return TripHeaderSkeleton();

    return Container(
      margin: EdgeInsets.only(top: 10.h, left: 16.h, right: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 218.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip?.name ?? "",
                  style: TextStyleHelper.instance.title20MediumRoboto.copyWith(
                    color: appTheme.colorFF2C3E50,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 7.h),
                Text(() {
                    final startStr = trip?.startDate != null ? DateTimeHelper.isoToLocalDate(trip?.startDate.toString()) : '';
                    final endStr = trip?.endDate != null ? DateTimeHelper.isoToLocalDate(trip?.endDate.toString()) : '';

                    if (startStr.isEmpty && endStr.isEmpty) return '';
                    if (startStr.isNotEmpty && endStr.isEmpty) return startStr;
                    if (startStr.isEmpty && endStr.isNotEmpty) return endStr;

                    return '$startStr - $endStr';
                  }(),
                  style: TextStyleHelper.instance.body14RegularRoboto.copyWith(
                    color: appTheme.colorFF747688,
                    height: 1.21,
                  ),
                ),
              ],
            ),
          ),
          CustomImageView(
            imagePath: trip?.image?.fileUrl,
            height: 80.h,
            width: 77.h,
            radius: BorderRadius.circular(10.h),
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }

  Widget _buildTimeLineTopForAgent(TripDetailProvider provider) {
    final trip = provider.tripDetails;

    if (session.userType.isAgent) {
      if (provider.isLoading) return CustomerCompactSkeleton();
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // InitialCircle(text: trip?.customer?.name.toString() ?? ""),
                CustomImageView(
                  imagePath: ImageConstant.img_profile_placeholder,
                  height: 35.h,
                  width: 35.h,
                  radius: BorderRadius.circular(22.h),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        trip?.referenceNo != null && trip!.referenceNo!.isNotEmpty
                            ? '#${trip.referenceNo}'
                            : '-',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              trip?.customer?.name ?? "",
                              style: TextStyleHelper.instance.title20MediumRoboto.copyWith(
                                color: appTheme.colorFF2C3E50,
                                height: 1.2,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            trip?.customerPhone ?? "",
                            style: TextStyle(fontSize: 12, color: appTheme.black),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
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
          ],
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }
}
