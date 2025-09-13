import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/documents/screens/doc_view_screen.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/screen/customer_screen.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/screen/food_options_screen.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/screen/getting_around_options_screen.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/screen/local_customs_options_page.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/screen/night_life_options_screen.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/screen/shopping_options_screen.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/screens/activities_src.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/screens/activity_view_src.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/screens/document_view_src.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/screens/things_to_do_screen.dart';
import '../src/bottom_navigation/screen/bottom_nav_widget.dart';
import '../src/documents/screens/doc_list_screen.dart';
import '../src/itinerary/all_trips/screen/past_all_trips_screen.dart';
import '../src/itinerary/itinerary_details/screen/agent_service_details.dart';
import '../src/support/faqs/screen/faq_screen.dart';
import '../src/home/home_main/screen/home_screen.dart';
import '../src/itinerary/itinerary_details/screen/customer_activity_details.dart';
import '../src/itinerary/itinerary_main/screen/itinerary_main_screen.dart';
import '../src/support/chat/screen/chat_screen.dart';
import '../src/login/screens/auth_screen.dart';
import '../src/login/screens/auth_verification_screen.dart';
import '../src/login/screens/welcome_screen.dart';
import '../src/notifications/screen /notifications_screen.dart';
import '../src/splash_screen/screens/splash_screen.dart';
import '../src/support/raise_concern/screen/raise_ticket_screen.dart';
import '../src/support/support_main/screen/support_screen.dart';
import '../src/support/support_tickets/screen/support_tickets_screen.dart';
import '../src/support/ticket_details/screen/ticket_detail_screen.dart';
import '../src/itinerary/itinerary_timeline/screen/itinerary_timeline_screen.dart';

class AppRoutes {
  static const String mainSrc = '/main_src',
      homeSrc = '/home_src',
      customerListPage = '/my_customers_src',
      tourDetailsViewAgentPage = '/tourDetailsViewAgentPage',
      tourDetailsViewCustomerPage = '/tourDetailsViewCustomerPage',
      timelineSrc = '/itinerary_detail_src',
      itineraryMainSrc = '/itinerary_main_src',
      documentsScreen = '/documents_screen',
      documentsViewScreen = '/documents_view_screen',
      supportSrc = '/support_src',
      faqScreen = '/faq_screen',
      notificationsSrc = '/notifications_src',
      raiseTicketSrc = '/raise_ticket_src',
      chatSrc = '/chat_src',
      ticketDetailSrc = '/ticket_detail_src',
      allTripsSrc = '/past_all_trips_src',
      supportTicketsSrc = '/support_tickets_src',
      authenticationSrc = '/authentication_src',
      welcomeSrc = '/welcome_src',
      authVerifySrc = '/auth_verify_src',

      cultureOptionSrc = '/culture_option_src',
      gettingAroundOptionSrc = '/getting_around_option_src',
      foodOptionSrc = '/food_option_src',
      shoppingOptionSrc = '/shopping_option_src',
      nightLifeOptionSrc = '/night_life_option_src',

      thingsToDoSrc = 'thingsToDoSrc',
      activitiesSrc = 'activitiesSrc',
      activitiesDocumentsSrc = 'activitiesDocumentsSrc',
      activitiesDocumentViewSrc = 'activitiesDocumentViewSrc',

      initialRoute = '/';

  static Map<String, WidgetBuilder> get routes => {
    mainSrc: (ctx) => MainSrc(),
    homeSrc:  (ctx) => const HomeSrc(),
    customerListPage: (ctx) => const CustomersSrc(),
    tourDetailsViewAgentPage: (ctx) => const TourDetailsAgentSrc(),
    tourDetailsViewCustomerPage: (ctx) => const TourDetailsCustomerSrc(),
    timelineSrc: (ctx) => const TimeLineSrc(),
    itineraryMainSrc:  (ctx) => const ItineraryMainSrc(),
    documentsScreen: (ctx) => const DocumentsScreen(),
    documentsViewScreen: (ctx) => const DocumentViewScreen(),
    supportSrc: (ctx) => const SupportSrc(),
    faqScreen: (ctx) => const FaqSrc(),
    notificationsSrc: (ctx) => const NotificationsSrc(),
    raiseTicketSrc: (ctx) => const RaiseTicketSrc(),
    chatSrc: (ctx) => const ChatSrc(),
    ticketDetailSrc: (ctx) => const TicketDetailSrc(),
    allTripsSrc: (ctx) => const PastAllTripsSrc(),
    supportTicketsSrc: (ctx) => const SupportTicketsSrc(),
    authenticationSrc: (ctx) => const AuthenticationSrc(),
    welcomeSrc: (ctx) => const WelcomeSrc(),
    authVerifySrc: (ctx) => const AuthVerifySrc(),

    cultureOptionSrc: (ctx) => const LocalCustomsCultureOptionsSrc(),
    gettingAroundOptionSrc: (ctx) => const GreetingAroundOptionsSrc(),
    foodOptionSrc: (ctx) => const FoodOptionsSrc(),
    shoppingOptionSrc: (ctx) => const ShoppingOptionsSrc(),
    nightLifeOptionSrc: (ctx) => const NightLifeOptionsSrc(),

    thingsToDoSrc: (ctx) => ThingsToDoScreen(),
    activitiesSrc: (ctx) => ActivitySrc(),
    activitiesDocumentsSrc: (ctx) => const ActivityDocumentsSrc(),
    activitiesDocumentViewSrc: (ctx) => const ActivityDocumentViewScreen(),


    initialRoute: (ctx) => const SplashSrc(),
  };
}
