
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_apis.dart';
import '../model/trip_details_model.dart';

class TripDetailProvider extends ChangeNotifier {
  String id = "";
  final PackagesRepository _repository = PackagesRepository();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  PackageData? _tripDetails;
  PackageData? get tripDetails => _tripDetails;

  void setId(String newId) {
    if (id != newId) {
      id = newId;
    }
  }

  Future<void> initialize() async {
    getTripDetails();
  }

  Future<void> getTripDetails() async {
    if (id.isEmpty) {
      print("TRIP ID MISSING");
      return;
    }

    clearData();

    _isLoading = true;
    notifyListeners();

    try {
      final data = await _repository.getTripDetails(id: id);
      _tripDetails = data;
    } catch (e) {
      _tripDetails = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearData() {
    _tripDetails = null;
    notifyListeners();
  }

}
