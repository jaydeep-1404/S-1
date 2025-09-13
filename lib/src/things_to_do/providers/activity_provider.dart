import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/apis/things_to_do_api_repo.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/model/things_model.dart';

import '../../../core/enums/common_enums.dart';

class ActivityProvider extends ChangeNotifier {
  final ThingsToDoApiRepo _repo = ThingsToDoApiRepo();

  /// Store the first Todo object from API
  List<Todo> todos = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    resetState();
    await loadTodos();
  }


  /// Load the first Todo from API
  Future<void> loadTodos() async {
    _setLoading(true);
    todos = [];

    try {
      final list = await _repo.getThingsToDoList();
      todos = list ?? [];
    } catch (e) {
      debugPrint("Error loading activities: $e");
    }

    _setLoading(false);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void resetState() {
    todos.clear();
    _isLoading = false;
    notifyListeners();
  }

}