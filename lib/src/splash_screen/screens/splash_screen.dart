import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import '../../../core/enums/common_enums.dart';
import '../../../core/services/local_storage_service.dart';

class SplashSrc extends StatefulWidget {
  const SplashSrc({Key? key}) : super(key: key);

  @override
  State<SplashSrc> createState() => _SplashSrcState();
}

class _SplashSrcState extends State<SplashSrc> {
  final PrefUtils _storage = PrefUtils();

  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      _checkLoginStatus();
    });
  }

  Future<void> _checkLoginStatus() async {
    final isLoggedIn = await _storage.getBool(PrefKeys.isLoggedIn) ?? false;
    final token = await _storage.getString(PrefKeys.accessToken);

    if (isLoggedIn && token != null) {
      NavigatorService.pushNamedAndRemoveUntil(AppRoutes.mainSrc);
    } else {
      NavigatorService.pushNamedAndRemoveUntil(AppRoutes.welcomeSrc);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: appTheme.colorFF3B0E79,
      body: Center(
        child: Image.asset(
          ImageConstant.splashLogo,
          width: size.width * 0.5,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
