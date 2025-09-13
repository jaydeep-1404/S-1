import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:sufalamtech_s_application_2/localization/provider/localization_provider.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/src/documents/providers/doc_download_provider.dart';
import 'package:sufalamtech_s_application_2/src/documents/providers/docs_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/provider/customer_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/provider/home_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/culture_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/food_options_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/getting_around_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/night_life_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/shopping_options_provider.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/provider/feedback_provider.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/provider/rating_provider.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/provider/itinerary_detail_provider.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_main/provider/itinerary_main_provider.dart';
import 'package:sufalamtech_s_application_2/src/login/providers/authentication_provider.dart';
import 'package:sufalamtech_s_application_2/src/notifications/provider/notifications_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/chat/provider/chat_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/provider/faq_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/provider/recent_tickets_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/support_main/provider/support_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/ticket_details/provider/ticket_detail_provider.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/providers/activity_provider.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/providers/rgt_data_provider.dart';
import '../../src/itinerary/all_trips/provider/past_trips_provider.dart';
import '../../src/support/raise_concern/provider/raise_ticket_provider.dart';

class AppProviders {
  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider(create: (_) => LocalizationProvider()),
    ChangeNotifierProvider(create: (_) => BottomNavProvider()),
    ChangeNotifierProvider(create: (_) => HomeProvider()),
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => NotificationsProvider()),
    ChangeNotifierProvider(create: (_) => CustomersProvider()),
    ChangeNotifierProvider(create: (_) => ItineraryMainSrcProvider()),
    ChangeNotifierProvider(create: (_) => DocsProvider()),
    ChangeNotifierProvider(create: (_) => DocDownloadProvider()),
    ChangeNotifierProvider(create: (_) => TripDetailProvider()),
    ChangeNotifierProvider(create: (_) => SupportProvider()),
    ChangeNotifierProvider(create: (_) => ChatProvider()),
    ChangeNotifierProvider(create: (_) => FaqProvider()),
    ChangeNotifierProvider(create: (_) => RaiseTicketProvider()),
    ChangeNotifierProvider(create: (_) => RecentTicketsProvider()),
    ChangeNotifierProvider(create: (_) => TicketDetailProvider()),
    ChangeNotifierProvider(create: (_) => AllTripsProvider()),
    ChangeNotifierProvider(create: (_) => RatingProvider()),
    ChangeNotifierProvider(create: (_) => FeedbackProvider()),
    ChangeNotifierProvider(create: (_) => ActivityProvider()),
    ChangeNotifierProvider(create: (_) => RgtProvider()),

    ChangeNotifierProvider(create: (_) => CultureOptionsProvider()),
    ChangeNotifierProvider(create: (_) => GettingAroundOptionsProvider()),
    ChangeNotifierProvider(create: (_) => FoodOptionsProvider()),
    ChangeNotifierProvider(create: (_) => ShoppingOptionsProvider()),
    ChangeNotifierProvider(create: (_) => NightLifeOptionProvider()),
  ];
}
