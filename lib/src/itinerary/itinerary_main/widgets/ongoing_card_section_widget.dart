
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/widgets/trip_card_widget.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import '../../../../core/services/app_session_service.dart';
import '../provider/itinerary_main_provider.dart';
import 'itinerary_schemers.dart';

class OngoingTripsSection extends StatefulWidget {
  final ItineraryMainSrcProvider provider;
  final PageController controller;

  const OngoingTripsSection({
    super.key,
    required this.provider,
    required this.controller,
  });

  @override
  State<OngoingTripsSection> createState() => _OngoingTripsSectionState();
}

class _OngoingTripsSectionState extends State<OngoingTripsSection> {
  final session = AppSessionService();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final provider = widget.provider;
    if (widget.controller.page != null) {
      final currentPage = widget.controller.page!.round();
      if (currentPage >= provider.ongoingTrips.length - 1) {
        provider.loadOngoingTrips();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = widget.provider;
    final trips = provider.ongoingTrips;

    if (provider.isLoadingOngoing) {
      return ItineraryTripCardSkeleton(isAgent: session.userType.isAgent);
    }

    if (trips.isEmpty) {
      return SizedBox.shrink();
      // Show a friendly empty state
      // return Container(
      //   width: double.infinity,
      //   height: 150,
      //   alignment: Alignment.center,
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       SizedBox(height: 12.h),
      //       Text(
      //         "No Ongoing Trips".tr(context),
      //         style: TextStyleHelper.instance.title16Medium.copyWith(color: appTheme.black),
      //       ),
      //     ],
      //   ),
      // );
    }
    // --- CUSTOMER: single trip card ---
    if (session.userType.isCustomer) {
      return TripCardWidget(item: trips.first);
    }

    // --- AGENT: PageView with pagination ---
    return SizedBox(
      height: 190,
      child: PageView.builder(
        controller: widget.controller,
        scrollDirection: Axis.horizontal,
        physics: const PageScrollPhysics(),
        itemCount: trips.length + (provider.isLoadingOngoing && provider.hasMoreOngoing ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < trips.length) {
            return Padding(
              padding: EdgeInsets.only(right: 8.h),
              child: TripCardWidget(item: trips[index]),
            );
          } else {
            return Padding(
              padding: EdgeInsets.only(right: 8.h),
              child: ItineraryTripCardSkeleton(isAgent: session.userType.isAgent),
            );
          }
        },
      ),
    );
  }
}
