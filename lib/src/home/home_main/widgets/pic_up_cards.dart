import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/provider/home_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/activity_card_widget.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/home_schemers.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/provider/itinerary_detail_provider.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';

import '../../../../core/services/contact_services.dart';
import '../../../../core/services/app_session_service.dart';

class PickupInfoCard extends StatelessWidget {
  final HomeProvider provider;
  final AppSessionService session;

  const PickupInfoCard({
    required this.provider,
    required this.session,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (provider.isActivitiesLoading) return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 16.h),
      child: const YourNextTripSkeleton(),
    );

    if (provider.firstActivity != null){
      return GestureDetector(
        onTap: () {
          Provider.of<TripDetailProvider>(context, listen: false).setId(provider.firstActivity?.package_id ?? "");
          NavigatorService.pushNamed(AppRoutes.timelineSrc);
        },
        child: Container(
          decoration: BoxDecoration(
            color: appTheme.whiteCustom,
            border: Border.all(color: appTheme.color336C757D),
            borderRadius: BorderRadius.circular(10.h),
          ),
          padding: EdgeInsets.only(top: 16.h, bottom: 16.h, right: 16.h),
          margin: EdgeInsets.symmetric(horizontal: 16.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomButton(
                      text: session.userType.isAgent
                          ? "your_upcoming_service_lbl".tr(context)
                          : "your_next_pickup_lbl".tr(context),
                      variant: CustomButtonVariant.gradient,
                      width: session.userType.isAgent ? 200 : 160,
                      onPressed: () {},
                    ),
                    SizedBox(height: 16.h),
                    _buildPickupDetails(
                      date: DateTimeHelper.isoToLocalDate(provider.firstActivity?.tourDate.toString()),
                      time: DateTimeHelper.isoToLocalHm(provider.firstActivity?.tourDate.toString()),
                      location: provider.firstActivity?.pickUpLocation,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16.h),
              provider.firstActivity?.phone != null
                  ? _buildCountdownSection(
                context,
                onQuickContact: () {
                  ContactService.callPhoneNumber(provider.firstActivity?.phone.toString() ?? "");
                },
              )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildPickupDetails({String? date, String? time, String? location}) {
    return Padding(
      padding: EdgeInsets.only(left: 16.h),
      child: Column(
        children: [
          _buildDetailRow(ImageConstant.img19x14, date ?? ''),
          SizedBox(height: 12.h),
          _buildDetailRow(ImageConstant.img1, time ?? ''),
          SizedBox(height: 12.h),
          _buildDetailRow(ImageConstant.img2, location ?? ''),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String iconPath, String text) {
    return Row(
      children: [
        CustomImageView(imagePath: iconPath),
        SizedBox(width: 12.h),
        Text(
          text,
          style: TextStyleHelper.instance.body14SemiBold,
        ),
      ],
    );
  }

  Widget _buildCountdownSection(BuildContext context,
      {required VoidCallback onQuickContact}) {
    return Column(
      children: [
        Text(
          "time_left_lbl".tr(context),
          style: TextStyleHelper.instance.body14Regular
              .copyWith(color: appTheme.colorFF2C3E50),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            _buildCountdownUnit(provider.days),
            SizedBox(width: 4.h),
            Text(':', style: TextStyleHelper.instance.title16Bold),
            SizedBox(width: 4.h),
            _buildCountdownUnit(provider.hours),
            SizedBox(width: 4.h),
            Text(':', style: TextStyleHelper.instance.title16Bold),
            SizedBox(width: 4.h),
            _buildCountdownUnit(provider.minutes),
          ],
        ),
        SizedBox(height: 16.h),
        GestureDetector(
          onTap: onQuickContact,
          child: Container(
            width: 108.h,
            height: 36.h,
            decoration: BoxDecoration(
              color: appTheme.colorFF2C3E50,
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: Center(
              child: Text(
                "quick_contact_lbl".tr(context),
                style: TextStyleHelper.instance.body12Medium,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCountdownUnit(String value) {
    return Container(
      width: 27.h,
      height: 27.h,
      decoration: BoxDecoration(
        color: appTheme.colorFFFF5252,
        borderRadius: BorderRadius.circular(4.h),
      ),
      child: Center(
        child: Text(
          value,
          style: TextStyleHelper.instance.title16Bold
              .copyWith(color: appTheme.whiteCustom),
        ),
      ),
    );
  }

  Widget emptyData() {
    return SizedBox(
      height: 100.h,
      child: Center(
        child: Text(
          "Empty",
          style: TextStyleHelper.instance.body14Regular
              .copyWith(color: appTheme.colorFF2C3E50),
        ),
      ),
    );
  }
}

class UpcomingActivitiesSection extends StatefulWidget {
  final HomeProvider provider;
  final PageController pageController;

  const UpcomingActivitiesSection({
    required this.provider,
    required this.pageController,
    super.key,
  });

  @override
  State<UpcomingActivitiesSection> createState() =>
      _UpcomingActivitiesSectionState();
}

class _UpcomingActivitiesSectionState extends State<UpcomingActivitiesSection> {
  final session = AppSessionService();
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = widget.pageController;
    _pageController.addListener(_pageScrollListener);
  }

  @override
  void dispose() {
    _pageController.removeListener(_pageScrollListener);
    super.dispose();
  }

  void _pageScrollListener() {
    final provider = widget.provider;
    if (!_pageController.hasClients || provider.isLoadingMoreActivities) return;
    if (_pageController.page != null &&
        _pageController.page! >= provider.otherActivities.length - 2 &&
        provider.hasMoreActivities) {
      provider.fetchActivities(isInitialLoad: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Text(
            session.userType.isCustomer ? "upcoming_activities_lbl".tr(context) : "upcoming_services_lbl".tr(context),
            style: TextStyleHelper.instance.title16Bold,
          ),
        ),
        SizedBox(height: 16.h),
        _activities(),
        SizedBox(height: 12.h),
      ],
    );
  }

  Widget _activities() {
    final provider = widget.provider;

    if (provider.isActivitiesLoading && provider.activities.isEmpty) {
      return const UpcomingActivitiesSkeletonList();
    }

    if (provider.otherActivities.isEmpty) return emptyData();

    final activities = provider.otherActivities;

    return SizedBox(
      height: 185.h,
      child: PageView.builder(
        controller: _pageController,
        itemCount: provider.hasMoreActivities ? activities.length + 1 : activities.length,
        itemBuilder: (context, index) {
          if (index >= activities.length) {
            return UpcomingActivityCardSkeleton();
          }

          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: ActivityCardWidget(activity: activities[index],),
          );
        },
      ),
    );
  }

  Widget emptyData() {
    return SizedBox(
      height: 100.h,
      child: Center(
        child: Text(
         session.userType.isAgent ? "No Services" : "No Activities",
          style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
            color: appTheme.colorFF2C3E50,
          ),
        ),
      ),
    );
  }
}