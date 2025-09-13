import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/core/services/temprature_service.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/apis/device_id_api.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/apis/logout_api.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_popups.dart';
import 'package:sufalamtech_s_application_2/widgets/toasts.dart';
import 'package:toastification/toastification.dart';

import '../../src/home/home_main/model/activity_model.dart';
import '../enums/common_enums.dart';
import 'location_service.dart';

class AppSessionService {
  static final AppSessionService _instance = AppSessionService._internal();
  factory AppSessionService() => _instance;
  AppSessionService._internal();

  final PrefUtils _storage = PrefUtils();

  String? _token;
  String? _refreshToken;
  UserType? _userType;
  bool _isLoggedIn = false;
  UserCurrentDetailsModel? _userCurrentInfo;
  static bool _isLoggingOut = false;

  String? get access_token => _token;
  String? get refreshToken => _refreshToken;
  UserType? get userType => _userType;
  bool get isLoggedIn => _isLoggedIn;
  UserCurrentDetailsModel? get userCurrentInfo => _userCurrentInfo;

  Future<void> init() async {
    await _storage.init();

    final storedToken = await _storage.getString(PrefKeys.accessToken);
    _token = (storedToken != null && storedToken.isNotEmpty) ? storedToken : null;

    final storedRefreshToken = await _storage.getString(PrefKeys.refreshToken);
    _refreshToken = (storedRefreshToken != null && storedRefreshToken.isNotEmpty) ? storedRefreshToken : null;

    final userRoleStr = await _storage.getString(PrefKeys.userRole);
    _userType = userTypeFromString(userRoleStr) ?? UserType.customer;

    _isLoggedIn = _token != null && _token!.isNotEmpty;
    DeviceIdRepo().getDeviceId();
  }


  Future<void> getLocationAndTempDetails() async {
    final data = await LocationService.getLocationData();
    final temperature = await WeatherService.getTemperature();
    final emoji = WeatherEmojiHelper.getWeatherEmoji(temperature ?? 0);

    _userCurrentInfo = UserCurrentDetailsModel(
      temperature: temperature != null ? '$temperature°C $emoji' : "",
      location: 'Today | ${data.city}, ${data.country}',
    );
  }

  void openHelp(context) {
    PopupHelper.showHelpPopup(context);
  }

  /// Open Feedback Screen
  void openFeedback(context, tourId, tourName) {
    PopupHelper.showFeedbackPopup(context,tourId: tourId, tourName: tourName);
  }

  Future<void> logoutUser({bool sessionExpireToast = false}) async {
    if (_isLoggingOut) return;
    _isLoggingOut = true;
    try {
      await LogoutApiRepository().callLogoutApi();
    } catch (e) {
      debugPrint("⚠️ Logout API failed: $e");
    }
    await clearSession();
    final context = NavigatorService.navigatorKey.currentContext;
    if (context != null) {
      Provider.of<BottomNavProvider>(context, listen: false).resetRoute();
    }

    if (sessionExpireToast){
      callToast("Your session has expired. Please log in again.",state: ToastificationType.error);
    }

    NavigatorService.pushNamedAndRemoveUntil(AppRoutes.authenticationSrc);
    _isLoggingOut = false;
  }

  Future<void> clearSession() async {
    await _storage.remove(PrefKeys.accessToken);
    await _storage.remove(PrefKeys.refreshToken);
    await _storage.remove(PrefKeys.isLoggedIn);
    await _storage.remove(PrefKeys.userId);
    await _storage.remove(PrefKeys.userRole);
    await _storage.remove(PrefKeys.userRoleId);

    _token = null;
    _refreshToken = null;
    _userType = null;
    _isLoggedIn = false;
  }

  UserType? userTypeFromString(String? str) {
    if (str == null) return null;
    switch (str.toLowerCase()) {
      case 'user':
      case 'customer':
        return UserType.customer;
      case 'agent':
        return UserType.agent;
      default:
        return null;
    }
  }


}
