import 'package:shared_preferences/shared_preferences.dart';
import '../enums/common_enums.dart';

class PrefUtils {
  static final PrefUtils _instance = PrefUtils._internal();
  factory PrefUtils() => _instance;
  PrefUtils._internal();

  SharedPreferences? _prefs;

  /// Initialize SharedPreferences instance
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Helper to get string key from enum
  String _keyName(PrefKeys key) => key.toString();

  /// Save String
  Future<bool> setString(PrefKeys key, String value) async {
    if (_prefs == null) await init();
    return _prefs!.setString(_keyName(key), value);
  }

  /// Read String
  String? getString(PrefKeys key) {
    return _prefs?.getString(_keyName(key));
  }

  /// Save bool
  Future<bool> setBool(PrefKeys key, bool value) async {
    if (_prefs == null) await init();
    return _prefs!.setBool(_keyName(key), value);
  }

  /// Read bool
  bool? getBool(PrefKeys key) {
    return _prefs?.getBool(_keyName(key));
  }

  /// Save int
  Future<bool> setInt(PrefKeys key, int value) async {
    if (_prefs == null) await init();
    return _prefs!.setInt(_keyName(key), value);
  }

  /// Read int
  int? getInt(PrefKeys key) {
    return _prefs?.getInt(_keyName(key));
  }

  /// Save double
  Future<bool> setDouble(PrefKeys key, double value) async {
    if (_prefs == null) await init();
    return _prefs!.setDouble(_keyName(key), value);
  }

  /// Read double
  double? getDouble(PrefKeys key) {
    return _prefs?.getDouble(_keyName(key));
  }

  /// Remove a value by key
  Future<bool> remove(PrefKeys key) async {
    if (_prefs == null) await init();
    return _prefs!.remove(_keyName(key));
  }

  /// Clear all preferences
  Future<bool> clear() async {
    if (_prefs == null) await init();
    return _prefs!.clear();
  }
}