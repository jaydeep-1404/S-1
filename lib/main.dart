import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'flavors.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sufalamtech_s_application_2/core/services/internet_service.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/core/services/notification_service.dart';
import 'package:sufalamtech_s_application_2/src/Global_apis/apis/refresh_token_api.dart';
import 'package:toastification/toastification.dart';
import 'core/all_providers/provider_list.dart';
import 'core/app_export.dart';
import 'core/enums/common_enums.dart';
import 'core/services/chat_service.dart';
import 'localization/app_localization.dart';
import 'localization/provider/localization_provider.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

var globalMessengerKey = GlobalKey<ScaffoldMessengerState>();
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

void mainCommon (){
  runApp(MyAppp());
}

class MyAppp extends StatelessWidget {
  const MyAppp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(child: Text("data")),
      ),
    );
  }
}

void mainCommon2() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    // await FirebaseService.instance.initialize();
    // FirebaseService.instance.setCustomKey('flavor', FlavorConfig.role);
    await dotenv.load(fileName: ".env");
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    await NotificationService().init();
    await FlutterDownloader.initialize(debug: true, ignoreSsl: true);
    await FreshChatService.instance.initialize();
    runApp(ToastificationWrapper(child: MyApp()));
    await PrefUtils().init();
    await AppSessionService().init();
    await AppSessionService().getLocationAndTempDetails();
    Future.delayed(Duration.zero, () {
      InternetConnectivityHelper.init();
    });

  }, (e, s) {
    debugPrint('Uncaught Error: $e');
    debugPrint('StackTrace: $s');
    // FirebaseService.instance.logError(e, s, fatal: true);
  });
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();
    LifecycleService.instance.init();
  }

  @override
  void dispose() {
    LifecycleService.instance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.providers,
      child: Sizer(
        builder: (context, orientation, deviceType) {
          return Consumer<LocalizationProvider>(
            builder: (context, localizationProvider, child) {
              return MaterialApp(
                title: FlavorConfig.name,
                debugShowCheckedModeBanner: false,
                theme: theme,
                navigatorKey: NavigatorService.navigatorKey,
                navigatorObservers: [routeObserver],
                localizationsDelegates: const [
                  AppLocalizationDelegate(),
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate
                ],
                locale: localizationProvider.locale,
                supportedLocales: const [Locale('en', ''), Locale('ar', '')],
                initialRoute: AppRoutes.initialRoute,
                routes: AppRoutes.routes,
              );
            },
          );
        },
      ),
    );
  }
}

class LifecycleService with WidgetsBindingObserver {
  static final LifecycleService instance = LifecycleService._internal();
  factory LifecycleService() => instance;

  LifecycleService._internal();

  Timer? _refreshTimer;
  final PrefUtils _storage = PrefUtils();
  final TokenRepository _tokenRepo = TokenRepository();

  void init() {
    WidgetsBinding.instance.addObserver(this);
    _startTokenRefreshLoop();
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refreshTimer?.cancel();
    _handleAppClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _onAppResumed();
        break;
      case AppLifecycleState.paused:
        _onAppPaused();
        break;
      case AppLifecycleState.inactive:
        _onAppInactive();
        break;
      case AppLifecycleState.detached:
        _handleAppClose();
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

  void _onAppResumed() {
    debugPrint("App Resumed");
    refreshToken();
  }

  void _onAppPaused() {
    debugPrint("App Paused");
  }

  void _onAppInactive() {
    debugPrint("App Inactive");
  }

  Future<void> _handleAppClose() async {
    debugPrint("App Closing... cleaning up");

    _refreshTimer?.cancel();

    InternetConnectivityHelper.dispose();
  }

  void _startTokenRefreshLoop() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(const Duration(minutes: 15), (t) {
      refreshToken();
    });
  }

  Future<void> refreshToken() async {
    final bool? isUserLogged = await _storage.getBool(PrefKeys.isLoggedIn) ?? false;
    final String? token = await _storage.getString(PrefKeys.refreshToken);

    if (isUserLogged! && token != null) {
      await _tokenRepo.refreshToken();
    }
  }
}
