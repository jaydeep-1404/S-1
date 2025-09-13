import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/model/rgt_data_model.dart';

import '../apis/things_to_do_api_repo.dart';

class RgtProvider extends ChangeNotifier {
  final ThingsToDoApiRepo _apiRepo = ThingsToDoApiRepo();

  RgtDataItemModel? _rgt;
  bool _isLoading = false;

  RgtDataItemModel? get rgt => _rgt;
  bool get isLoading => _isLoading;

  /// Load the first RGT record from API
  Future<void> loadRgt() async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _apiRepo.getFirstRgt();
      _rgt = result;
    } catch (e) {
      _rgt = null;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Refresh the RGT record
  Future<void> refreshRgt() async {
    await loadRgt();
  }
}