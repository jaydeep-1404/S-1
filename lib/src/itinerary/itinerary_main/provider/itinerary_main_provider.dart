import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_apis.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/model/past_trips_model.dart';
import '../../../../core/services/app_session_service.dart';
import '../../../../core/services/debouncer.dart';

class ItineraryMainSrcProvider extends ChangeNotifier {
  final searchCtrl = TextEditingController();

  final _apiRepo = PackagesRepository(), session = AppSessionService(), _debouncer = Debouncer();

  List<PackagesListModel> ongoingTrips = [], upcomingTrips = [], completedTrips = [];
  bool isLoadingOngoing = false, isLoadingUpcoming = false, isLoadingCompleted = false;
  bool hasMoreOngoing = true, hasMoreUpcoming = true, hasMoreCompleted = true;
  int _ongoingPage = 1, _upcomingPage = 1, _completedPage = 1;
  final int _itemsPerPage = 10;
  PackageStatus _status = PackageStatus.ongoing;
  PackageStatus get status => _status;


  set status(PackageStatus newStatus) {
    if (_status != newStatus) {
      _status = newStatus;
      notifyListeners();
    }
  }

  Future<void> initialize() async {
    try {
      resetState();
      await loadData();
    } finally {
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await loadData();
  }

  void onSearchChanged(String query) {
    _debouncer.run(() async {
      await loadData();
    });
  }


  Future<void> loadData() async {
    if (session.userType.isCustomer) {
      await Future.wait([
        loadOngoingTrips(refresh: true),
        loadCompletedTrips(refresh: true),
      ]);
    }

    if (session.userType.isAgent) {
      await Future.wait([
        loadOngoingTrips(refresh: true),
        loadCompletedTrips(refresh: true),
        loadUpcomingTrips(refresh: true),
      ]);
    }
  }

  // ---------------- Ongoing ----------------
  Future<void> loadOngoingTrips({bool refresh = false}) async {
    try {
      if (isLoadingOngoing) return;

      isLoadingOngoing = true;
      notifyListeners();

      if (refresh) {
        _ongoingPage = 1;
        hasMoreOngoing = true;
        ongoingTrips.clear();
      }

      if (!hasMoreOngoing) return;

      final trips = await _apiRepo.getTrips(
        page: _ongoingPage,
        itemsPerPage: _itemsPerPage,
        searchQuery: searchCtrl.text.trim(),
        status: PackageStatus.ongoing,
      );

      if (trips.isEmpty || trips.length < _itemsPerPage) {
        hasMoreOngoing = false;
      }

      ongoingTrips.addAll(trips);
      _ongoingPage++;
    } catch (e) {
      if (refresh) ongoingTrips = [];
    } finally {
      isLoadingOngoing = false;
      notifyListeners();
    }
  }

  // ---------------- Upcoming ----------------
  Future<void> loadUpcomingTrips({bool refresh = false}) async {
    try {
      if (isLoadingUpcoming) return;

      isLoadingUpcoming = true;
      notifyListeners();

      if (refresh) {
        _upcomingPage = 1;
        hasMoreUpcoming = true;
        upcomingTrips.clear();
      }

      if (!hasMoreUpcoming) return;

      final trips = await _apiRepo.getTrips(
        page: _upcomingPage,
        itemsPerPage: _itemsPerPage,
        searchQuery: searchCtrl.text.trim(),
        status: PackageStatus.upcoming,
      );

      if (trips.isEmpty || trips.length < _itemsPerPage) {
        hasMoreUpcoming = false;
      }

      upcomingTrips.addAll(trips);
      _upcomingPage++;
    } catch (e) {
      if (refresh) upcomingTrips = [];
    } finally {
      isLoadingUpcoming = false;
      notifyListeners();
    }
  }

  // ---------------- Completed ----------------
  Future<void> loadCompletedTrips({bool refresh = false}) async {
    try {
      if (isLoadingCompleted) return;

      isLoadingCompleted = true;
      notifyListeners();

      if (refresh) {
        _completedPage = 1;
        hasMoreCompleted = true;
        completedTrips.clear();
      }

      if (!hasMoreCompleted) return;

      final trips = await _apiRepo.getTrips(
        page: _completedPage,
        itemsPerPage: _itemsPerPage,
        searchQuery: searchCtrl.text.trim(),
        status: PackageStatus.completed,
      );

      if (trips.isEmpty || trips.length < _itemsPerPage) {
        hasMoreCompleted = false;
      }

      completedTrips.addAll(trips);
      _completedPage++;
    } catch (e) {
      if (refresh) completedTrips = [];
    } finally {
      isLoadingCompleted = false;
      notifyListeners();
    }
  }

  void resetState() {
    ongoingTrips.clear();
    upcomingTrips.clear();
    completedTrips.clear();
    searchCtrl.clear();

    isLoadingOngoing = false;
    isLoadingUpcoming = false;
    isLoadingCompleted = false;

    hasMoreOngoing = true;
    hasMoreUpcoming = true;
    hasMoreCompleted = true;

    _ongoingPage = 1;
    _upcomingPage = 1;
    _completedPage = 1;
  }
}
