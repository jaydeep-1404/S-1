import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/core/services/app_session_service.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/widgets/bottom_nav_components.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/screens/things_to_do_screen.dart';
import '../../../core/app_export.dart';
import '../../documents/screens/doc_list_screen.dart';
import '../../home/home_main/screen/home_screen.dart';
import '../../itinerary/itinerary_main/screen/itinerary_main_screen.dart';
import '../../support/support_main/screen/support_screen.dart';
import '../provider/bottom_nav_provider.dart';

class MainSrc extends StatelessWidget {
  MainSrc({Key? key}) : super(key: key);
  final session = AppSessionService();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BottomNavProvider>(context);

    /// Dynamically manage screens list
    final List<Widget> screens = [
      HomeSrc(),
      ItineraryMainSrc(),
      DocumentsScreen(),
      if (session.userType.isCustomer) ThingsToDoScreen(),
      SupportSrc(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: provider.index,
        children: screens,
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: provider.index,
        onItemTapped: (i) => provider.changeTab(i, status: PackageStatus.upcoming, context: context,),
      ),
    );
  }
}