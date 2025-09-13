
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/all_trips/provider/past_trips_provider.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/widgets/itinerary_schemers.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/widgets/ongoing_card_section_widget.dart';
import 'package:sufalamtech_s_application_2/widgets/common_header_container.dart';
import 'package:sufalamtech_s_application_2/widgets/common_serch_field.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../../../core/services/app_session_service.dart';
import '../../../../widgets/custom_image_view.dart';
import '../provider/itinerary_main_provider.dart';
import '../widgets/trip_card_widget.dart';

class ItineraryMainSrc extends StatefulWidget {
  const ItineraryMainSrc({Key? key}) : super(key: key);

  @override
  State<ItineraryMainSrc> createState() => _ItineraryMainSrcState();
}

class _ItineraryMainSrcState extends State<ItineraryMainSrc> {
  late PageController _activityCtrl;
  late ItineraryMainSrcProvider tripListProvider;
  final session = AppSessionService();

  @override
  void initState() {
    super.initState();
    tripListProvider = Provider.of<ItineraryMainSrcProvider>(context, listen: false);
    tripListProvider.initialize();
    _activityCtrl = PageController(viewportFraction: 1);
  }

  @override
  void dispose() {
    _activityCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("package-src"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0) {
          // tripListProvider.initialize();
        } else {
          // tripListProvider.resetState();
        }
      },
      child: Scaffold(
        backgroundColor: appTheme.colorFFF5F5F5,
        body: Consumer<ItineraryMainSrcProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async => tripListProvider.refresh(),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          _buildHeaderSection(provider),
                          _buildContentSection(provider),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderSection(ItineraryMainSrcProvider provider) {
    return HeaderContainer(
      child: Column(
        children: [
          _buildAppBar(),
          _buildPageTitle(),
          SizedBox(height: 5.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.h),
            child: _buildSearchBar(provider),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: EdgeInsets.only(left: 16.h, right: 16.h),
      child: SafeArea(
        top: true,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomImageView(imagePath: ImageConstant.imgMenu03, height: 24.h, width: 24.h),
            CustomImageView(
              imagePath: ImageConstant.imgBell01,
              height: 24.h,
              width: 24.h,
              onTap: () => NavigatorService.pushNamed(AppRoutes.notificationsSrc),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageTitle() {
    return Padding(
      padding: EdgeInsets.only(left: 16.h, top: 20.h),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          session.userType.isAgent ? "my_customers_itineraries_lbl".tr(context) : "my_itinerary_lbl".tr(context),
          style: TextStyleHelper.instance.title18SemiBold.copyWith(color: appTheme.white),
        ),
      ),
    );
  }

  Widget _buildSearchBar(ItineraryMainSrcProvider provider) {
    String hint = session.userType.isAgent ? "agent_home_search_hint_lbl".tr(context) : "search_lbl".tr(context);
    return AppBarSearchWidget(
      hintText: hint,
      controller: provider.searchCtrl,
      onChanged: provider.onSearchChanged,
    );
  }

  Widget _buildContentSection(ItineraryMainSrcProvider provider) {
    return Transform(
      transform: Matrix4.translationValues(0, -65.h, 0),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 16.h, right: session.userType.isCustomer ? 16.h : 8.h),
            child: OngoingTripsSection(
              provider: provider,
              controller: _activityCtrl,
            ),
          ),
          SizedBox(height: 16.h),
          _buildTripsHeader(provider),
          if (session.userType.isCustomer)...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              child: _buildCompletedTripList(provider),
            ),
          ],
          if (session.userType.isAgent)...[
            if (tripListProvider.status == PackageStatus.upcoming)...[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: _buildUpcomingTripList(provider),
              ),
            ] else if (tripListProvider.status == PackageStatus.completed)...[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: _buildCompletedTripList(provider),
              ),
            ] else ...[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: _buildUpcomingTripList(provider),
              ),
            ]
          ],
          SizedBox(height: 100.h),
        ],
      ),
    );
  }

  Widget _buildTripsHeader(ItineraryMainSrcProvider provider) {
    var title = "";
    if (session.userType.isCustomer){
      title = "past_trips_lbl".tr(context);
    }
    if (session.userType.isAgent){
      if (tripListProvider.status == PackageStatus.upcoming){
        title = "upcoming_trips_lbl".tr(context);
      } else if (tripListProvider.status == PackageStatus.completed){
        title = "completed_trips_lbl".tr(context);
      } else if (tripListProvider.status == PackageStatus.ongoing){
        title = "ongoing_trips_lbl".tr(context);
      } else {
        title = "upcoming_trips_lbl".tr(context);
      }
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyleHelper.instance.title16Medium.copyWith(
              color: provider.ongoingTrips.isEmpty ? appTheme.white : appTheme.black,
            ),
          ),
          GestureDetector(
            onTap: () {
              Provider.of<AllTripsProvider>(context, listen: false).status = tripListProvider.status;
              NavigatorService.pushNamed(AppRoutes.allTripsSrc);
            },
            child: Text(
              "show_all_lbl".tr(context),
              style: TextStyleHelper.instance.body14Medium.copyWith(
                color: provider.ongoingTrips.isEmpty ? appTheme.white : appTheme.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingTripList(ItineraryMainSrcProvider provider) {
    final trips = provider.upcomingTrips.take(10).toList();
    final isLoading = provider.isLoadingUpcoming;

    if (isLoading && trips.isEmpty) return PastRecordsSkeleton(isAgent: session.userType.isAgent);

    if (trips.isEmpty) return _buildEmptyTrips();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final ticket = trips[index];
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: TripCardWidget(item: ticket),
        );
      },
    );
  }

  Widget _buildCompletedTripList(ItineraryMainSrcProvider provider) {
    final trips = provider.completedTrips.take(10).toList();
    final isLoading = provider.isLoadingCompleted;

    if (isLoading && trips.isEmpty) return PastRecordsSkeleton(isAgent: session.userType.isAgent);

    if (trips.isEmpty) return _buildEmptyTrips();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final ticket = trips[index];
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: TripCardWidget(item: ticket),
        );
      },
    );
  }

  Widget _buildEmptyTrips() => Center(
    child: Center(
      child: Text(
        "no_trips_found_lbl".tr(context),
        style: TextStyleHelper.instance.title16Medium.copyWith(color: appTheme.black),
      ),
    ),
  );
}


