import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/all_trips/provider/past_trips_provider.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/widgets/itinerary_schemers.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/widgets/trip_card_widget.dart';
import 'package:sufalamtech_s_application_2/widgets/common_header_container.dart';
import 'package:sufalamtech_s_application_2/widgets/common_serch_field.dart';
import '../../../../core/services/app_session_service.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_image_view.dart';

class PastAllTripsSrc extends StatefulWidget {
  const PastAllTripsSrc({Key? key}) : super(key: key);

  @override
  State<PastAllTripsSrc> createState() => _PastAllTripsSrcState();
}

class _PastAllTripsSrcState extends State<PastAllTripsSrc> {
  final session = AppSessionService();
  late ScrollController _scrollCtrl;

  @override
  void initState() {
    super.initState();
    _scrollCtrl = ScrollController()..addListener(_onScroll);
    Future.microtask(() {
      loadData();
    });
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  void loadData() {
    Provider.of<AllTripsProvider>(context, listen: false).loadTrips();
  }

  void _onScroll() {
    final provider = Provider.of<AllTripsProvider>(context, listen: false);
    if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 100) {
      provider.loadMoreTrips();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      body: Consumer<AllTripsProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              HeaderContainer(),
              Positioned(
                left: 16.h,
                right: 16.h,
                child: _buildAppBar(provider),
              ),
              Padding(
                padding: EdgeInsets.only(top: 150.h, left: 16.h, right: 16.h),
                child: RefreshIndicator(
                  onRefresh: () async {
                    loadData();
                  },
                  child: _buildPastTripsList(provider),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAppBar(AllTripsProvider provider) {
    return SafeArea(
      top: true,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButtonWidget(
                isWhite: true,
                onTap: () => NavigatorService.goBack(),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    "All Trips",
                    style: TextStyleHelper.instance.title20Medium.copyWith(
                      color: appTheme.whiteCustom,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => NavigatorService.pushNamed(AppRoutes.notificationsSrc),
                child: CustomImageView(
                  imagePath: ImageConstant.imgBell01,
                  height: 24.h,
                  width: 24.h,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildSearchBar(provider),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildSearchBar(AllTripsProvider provider) {
    return AppBarSearchWidget(
      hintText: "search_lbl".tr(context),
      controller: provider.searchCtrl,
      onChanged: provider.onSearchChanged,
    );
  }

  Widget _buildPastTripsList(AllTripsProvider provider) {
    final trips = provider.tripList;

    if (provider.isLoading) {
      return PastRecordsSkeleton(isAgent: session.userType.isAgent);
    }

    if (trips.isEmpty) {
      return Center(
        child: Text(
          "no_trips_found_lbl".tr(context),
          style: TextStyleHelper.instance.title16Medium.copyWith(color: appTheme.black),
        ),
      );
    }

    return ListView.builder(
      controller: _scrollCtrl,
      padding: EdgeInsets.only(bottom: 80.h),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: trips.length + (provider.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == trips.length) {
          return ItineraryTripCardSkeleton(isAgent: session.userType.isAgent);
        }

        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: TripCardWidget(item: trips[index]),
        );
      },
    );
  }

}
