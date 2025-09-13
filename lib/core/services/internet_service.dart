import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import '../../widgets/toasts.dart';

class InternetConnectivityHelper {
  static bool _connected = true;
  static bool get connected => _connected;

  static bool initialCheckDone = false;
  static StreamSubscription<List<ConnectivityResult>>? _subscription;
  static PublishSubject<bool> connectivityStream = PublishSubject<bool>();

  static Function retryAPICallback = () {};

  static init() async {
    _connected = await InternetConnectionChecker().hasConnection;
    initialCheckDone = true;
    connectivityStream.add(_connected);

    _subscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) async {
      if (result.any((element) =>
      element == ConnectivityResult.wifi || element == ConnectivityResult.mobile)) {
        bool hasConnection = await InternetConnectionChecker().hasConnection;
        _handleStatusChange(hasConnection);
      } else {
        _handleStatusChange(false);
      }
    });


    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_connected) {
        callNetworkToast('No internet connection', NetworkToastType.internetLost);
      }
    });
  }

  static void _handleStatusChange(bool hasConnection) {
    if (_connected == hasConnection) return;
    _connected = hasConnection;
    connectivityStream.add(_connected);

    if (hasConnection) {
      callNetworkToast('You are back online', NetworkToastType.reconnected);
      retryAPICallback();
    } else {
      callNetworkToast('No internet connection', NetworkToastType.internetLost);
    }
  }

  static dispose() {
    _subscription?.cancel();
  }
}
