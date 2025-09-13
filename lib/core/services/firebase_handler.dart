import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  FirebaseService._privateConstructor();
  static final FirebaseService instance = FirebaseService._privateConstructor();

  /// Initialize Firebase and Crashlytics safely
  Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      debugPrint("✅ Firebase initialized successfully");

      // Catch Flutter framework errors
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

    } catch (e, s) {
      debugPrint("⚠️ Firebase initialization failed: $e");
      debugPrint("StackTrace: $s");
    }
  }

  /// Log non-fatal errors
  void logError(Object error, StackTrace stack, {bool fatal = false}) {
    debugPrint("🚨 Logged Error: $error");
    try {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: fatal);
    } catch (_) {
      // Do nothing if Firebase not available
    }
  }

  /// Log custom messages
  void log(String message) {
    debugPrint("📌 Firebase Log: $message");
    try {
      FirebaseCrashlytics.instance.log(message);
    } catch (_) {
      // Do nothing if Firebase not available
    }
  }

  /// Set custom keys (e.g., flavor, user id)
  void setCustomKey(String key, Object value) {
    try {
      FirebaseCrashlytics.instance.setCustomKey(key, value);
    } catch (_) {
      // Do nothing if Firebase not available
    }
  }
}
