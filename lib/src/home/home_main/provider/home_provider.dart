import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/core/services/debouncer.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/apis/profile_api.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/models/responces/profile_data_model.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/api/home_api_repo.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/model/agent_services_model.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/model/trivia_item_model.dart';
import '../../../../core/services/app_session_service.dart';
import '../model/activity_model.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';

class HomeProvider extends ChangeNotifier {
  final HomeApiRepo _repo = HomeApiRepo();
  final session = AppSessionService();
  final _repository = ProfileApiRepository();
  final _debouncer = Debouncer();

  ProfileDataModel? profile;
  AgentPackagesStatsModel? agentStats;
  List<TriviaItemModel> banners = [];
  List<ServicesDataModel> activities = [];
  ServicesDataModel? firstActivity;
  final searchCtrl = TextEditingController();

  // Pagination fields for activities
  int currentActivitiesPage = 1;
  final int activitiesPageSize = 10;
  bool hasMoreActivities = true;
  bool isLoadingMoreActivities = false;

  bool isLoading = true;
  bool isProfileLoading = true;
  bool isStatsLoading = false;
  bool isBannersLoading = false;
  bool isActivitiesLoading = false;

  Duration timeLeft = Duration.zero;
  bool isCountdownOver = false;

  // Getter for countdown formatting
  String get days => timeLeft.inDays.toString().padLeft(2, '0');
  String get hours => (timeLeft.inHours % 24).toString().padLeft(2, '0');
  String get minutes => (timeLeft.inMinutes % 60).toString().padLeft(2, '0');
  String get seconds => (timeLeft.inSeconds % 60).toString().padLeft(2, '0');

  // Skip first activity for "otherActivities" list
  List<ServicesDataModel> get otherActivities {
    if (activities.length <= 1) return [];
    return activities.sublist(1);
  }

  /// Initialize provider (first load)
  Future<void> initialize() async {
    resetState();
    isLoading = true;
    notifyListeners();

    try {
      if (session.userType.isCustomer) {
        await Future.wait([
          fetchProfile(),
          fetchBanners(),
          fetchActivities(isInitialLoad: true),
        ]);
      }

      if (session.userType.isAgent) {
        await Future.wait([
          fetchProfile(),
          fetchAgentStats(),
          fetchActivities(isInitialLoad: true),
        ]);
      }
    } catch (e) {
      debugPrint("Error initializing home: $e");
    }

    _startFirstActivityCountdown();

    isLoading = false;
    notifyListeners();
  }

  /// Fetch agent stats
  Future<void> fetchProfile() async {
    isProfileLoading = true;
    notifyListeners();

    try {
      final result = await _repository.getProfile();
      profile = result;
    } catch (e) {
    } finally {
      isProfileLoading = false;
      notifyListeners();
    }
  }

  /// Fetch agent stats
  Future<void> fetchAgentStats() async {
    isStatsLoading = true;
    notifyListeners();

    try {
      agentStats = await _repo.getAgentStats();
    } catch (e) {
      agentStats = null;
    }

    isStatsLoading = false;
    notifyListeners();
  }

  /// Fetch banners
  Future<void> fetchBanners() async {
    isBannersLoading = true;
    notifyListeners();

    try {
      banners = await _repo.getBanners(
        search: searchCtrl.text.trim().isNotEmpty ? searchCtrl.text.trim() : null,
      );
    } catch (e) {
      banners = [];
    }

    isBannersLoading = false;
    notifyListeners();
  }

  /// Fetch activities with pagination
  Future<void> fetchActivities({bool isInitialLoad = false}) async {
    if (isInitialLoad) {
      isActivitiesLoading = true;
      currentActivitiesPage = 1;
      hasMoreActivities = true;
      activities.clear();
      notifyListeners();
    } else {
      if (isLoadingMoreActivities || !hasMoreActivities) return;
      isLoadingMoreActivities = true;
      notifyListeners();
    }

    try {
      final newActivities = await _repo.getServices(
        page: currentActivitiesPage,
        itemsPerPage: activitiesPageSize,
        search: searchCtrl.text.trim().isNotEmpty ? searchCtrl.text.trim() : null,
      );

      if (newActivities.isNotEmpty) {
        activities.addAll(newActivities);
        currentActivitiesPage++;
        hasMoreActivities = newActivities.length == activitiesPageSize;
      } else {
        hasMoreActivities = false;
      }

      firstActivity = activities.isNotEmpty ? activities.first : null;
    } catch (e) {
      if (isInitialLoad) activities = [];
      firstActivity = activities.isNotEmpty ? activities.first : null;
      hasMoreActivities = false;
    }

    isActivitiesLoading = false;
    isLoadingMoreActivities = false;
    notifyListeners();
  }

  /// Start countdown for the first activity
  void _startFirstActivityCountdown() {
    final tourDateIso = firstActivity?.tourDate;

    if (tourDateIso == null) {
      timeLeft = Duration.zero;
      isCountdownOver = true;
      notifyListeners();
      return;
    }

    CounterHelper.startCountdown(
      iso: tourDateIso.toString(),
      onTick: (remaining) {
        timeLeft = remaining;
        isCountdownOver = remaining == Duration.zero;
        notifyListeners();
      },
    );
  }

  void onSearchChanged(String query) {
    _debouncer.run(() async {
      await fetchBanners();
      await fetchActivities(isInitialLoad: true);
    });
  }


  /// Reset provider state
  void resetState() {
    agentStats = null;
    banners = [];
    activities = [];
    firstActivity = null;
    searchCtrl.clear();

    currentActivitiesPage = 1;
    hasMoreActivities = true;
    isLoadingMoreActivities = false;

    timeLeft = Duration.zero;
    isCountdownOver = false;

    isLoading = true;
    isStatsLoading = false;
    isBannersLoading = false;
    isActivitiesLoading = false;
  }
}

