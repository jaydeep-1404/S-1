import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/core/services/debouncer.dart';
import '../../itinerary_apis.dart';
import '../../itinerary_main/model/past_trips_model.dart';
import '../../../../core/services/app_session_service.dart';

class AllTripsProvider extends ChangeNotifier {
  final PackagesRepository _repository = PackagesRepository();
  final session = AppSessionService();

  final searchCtrl = TextEditingController();
  List<PackagesListModel> tripList = [];
  final _debouncer = Debouncer();
  PackageStatus? _status;

  PackageStatus? get status => _status;

  set status(PackageStatus? newStatus) {
    if (_status != newStatus) {
      _status = newStatus;
      loadTrips(reset: true);
      notifyListeners();
    }
  }

  bool isLoading = true;
  bool isLoadingMore = false;
  bool hasMoreData = true;

  int currentPage = 1;
  final int pageSize = 10;


  Future<void> loadTrips({bool reset = true}) async {
    if (reset) {
      isLoading = true;
      currentPage = 1;
      hasMoreData = true;
      tripList.clear();
      notifyListeners();
    }

    try {

      final newTrips = await _repository.getTrips(
        page: currentPage,
        itemsPerPage: pageSize,
        searchQuery: searchCtrl.text.trim(),
        status: getStatus()
      );

      if (reset) {
        tripList = newTrips;
      } else {
        tripList.addAll(newTrips);
      }

      hasMoreData = newTrips.length == pageSize;
      if (hasMoreData) currentPage++;
    } catch (e) {
      hasMoreData = false;
    }

    isLoading = false;
    isLoadingMore = false;
    notifyListeners();
  }

  void onSearchChanged(String query) {
    _debouncer.run(() {
      loadTrips(reset: true);
    });
  }

  void loadMoreTrips() {
    if (isLoadingMore || !hasMoreData) return;
    isLoadingMore = true;
    notifyListeners();
    loadTrips(reset: false);
  }

  PackageStatus? getStatus() {
    if (session.userType.isCustomer) {
      return PackageStatus.completed;
    }
    if (session.userType.isAgent) {
      return _status;
    };
    return null;
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    _debouncer.cancel();
    super.dispose();
  }
}

