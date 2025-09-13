import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndpoints {

  /// local
  // static const String baseUrl = 'http://192.168.1.5:3080/api/core';

  /// dev
  static const String baseUrl = 'https://turningpoint.secretdemo.com/api/core';

  /// production
  // static const String baseUrl = 'http://localhost:3080';

  static const String loginUrl = '/auth/send-otp';
  static const String authVerifyUrl = '/auth/verify-otp';
  static const String authGetDeviceIdUrl = '/auth/register-device-token';
  static const String registerDeviceTokenUrl = '/auth/register-device-token';
  static const String refreshTokenUrl = '/auth/refresh-token';
  static const String logoutUrl = '/auth/logout';
  static const String getProfileUrl = '/auth/profile';

  static const String ratingCreateUrl = '/ratings';
  static const String feedbackCreateUrl = '/feedbacks';
  static const String fileUploadUrl = '/files';

  static const String getAllPackagesUrl = '/packages';
  static const String getAllCustomerVisePackagesUrl = '/customer-wise-packages?';
  static const String getAllCustomersUrl = '/customers';
  static const String getAllNotificationUrl = '/notification';
  static const String getAllServicesUrl = '/dashboard/upcoming-services';
  static const String getAllFaqsUrl = '/faqs';
  static const String getAllDocsUrl = '/dashboard/documents';
  static const String getAgentStatsUrl = '/dashboard/agent-statistics';
  static const String getCustomerTriviaUrl = '/trivia';
  static const String getTourGuideListUrl = '/tour-guide-type';
  static const String getThingsToDoListUrl = '/things-to-do';
  static const String getRgtUrl = '/rgt';


}

class FreshChatConsts {
  static final String supportDomain = dotenv.env['SUPPORT_DOMAIN'] ?? '';
  static final String appId = dotenv.env['APP_ID'] ?? '';
  static final String appKey = dotenv.env['APP_KEY'] ?? '';
  static final String chatDomain = dotenv.env['CHAT_DOMAIN'] ?? '';
  static final String apiKeyForTickets = dotenv.env['API_KEY_FOR_TICKETS'] ?? '';
}
