import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';

import '../../../core/app_export.dart';
import '../../itinerary/itinerary_main/provider/itinerary_main_provider.dart';

class BottomNavProvider extends ChangeNotifier {
  int index = 0;

  void changeTab(int index,{PackageStatus? status, context}) {
    this.index = index;
    Provider.of<ItineraryMainSrcProvider>(context, listen: false).status = status ?? PackageStatus.upcoming;
    notifyListeners();
  }

  void resetRoute(){
    this.index = 0;
  }

}