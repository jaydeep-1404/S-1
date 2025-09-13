import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/apis/tour_guide_apis.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/model/tour_guide_model.dart';

class FoodOptionsProvider extends ChangeNotifier {
  final _repo = TourGuideApiRepo();

  bool isLoading = true;
  TourGuideItemModel? item;

  Future<void> fetchData() async {
    isLoading = true;
    notifyListeners();

    try {
      item = await _repo.getTourGuideFirstItem(title: "Food");
    } catch (e) {
      item = null;
    }

    isLoading = false;
    notifyListeners();
  }
}

