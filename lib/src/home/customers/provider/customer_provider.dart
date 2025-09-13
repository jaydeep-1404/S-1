import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/api/customer_api.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/model/customer_model.dart';
import '../../../../core/services/debouncer.dart';

class CustomersProvider with ChangeNotifier {
  final searchCtrl = TextEditingController();
  List<CustomerListItemModel> tripList = [];
  final _debouncer = Debouncer();
  final _repository = CustomerApiRepo();
  PackageStatus? selectedStatus;

  bool isLoading = true;
  bool isLoadingMore = false;
  bool hasMoreData = true;

  int currentPage = 1;
  final int pageSize = 10;


  /// Initialize provider: clear state and load first page
  Future<void> initialize() async {
    resetStates();
    await loadCustomers(reset: true);
  }

  /// Load customers, supports pagination
  Future<void> loadCustomers({bool reset = true}) async {
    if (reset) {
      isLoading = true;
      currentPage = 1;
      hasMoreData = true;
      tripList.clear();
      notifyListeners();
    }

    print("STATUS :- ${selectedStatus?.value}");

    try {
      final newTrips = await _repository.getAllTrips(
        page: currentPage,
        itemsPerPage: pageSize,
        searchQuery: searchCtrl.text.trim(),
        status: selectedStatus ?? null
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

  /// Debounced search
  void onSearchChanged(String query) {
    _debouncer.run(() {
      loadCustomers(reset: true);
    });
  }

  /// Load more for pagination
  void loadMoreTrips() {
    if (isLoadingMore || !hasMoreData) return;
    isLoadingMore = true;
    notifyListeners();
    loadCustomers(reset: false);
  }

  /// Reset all states
  void resetStates() {
    tripList.clear();
    isLoading = true;
    isLoadingMore = false;
    hasMoreData = true;
    currentPage = 1;
    searchCtrl.clear();
    notifyListeners();
  }

  /// Reset all states
  Future<void> refresh() async {
    await loadCustomers(reset: true);
  }

  void setStatusFilter(PackageStatus? status) => selectedStatus = status;

  @override
  void dispose() {
    searchCtrl.dispose();
    _debouncer.cancel();
    super.dispose();
  }
}