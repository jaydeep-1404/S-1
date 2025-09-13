import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/apis/logout_api.dart';
import '../../../../core/app_export.dart';
import '../../../../core/services/chat_service.dart';
import '../../../global_apis/apis/profile_api.dart';
import '../../../global_apis/models/responces/profile_data_model.dart';
import '../model/support_help_center_model.dart';
import '../model/support_option_model.dart';
import '../../../../core/services/app_session_service.dart';

class SupportProvider extends ChangeNotifier {
  late SupportHelpCenterModel supportHelpCenterModel;
  final session = AppSessionService();
  final _repository = ProfileApiRepository();
  final _storage = PrefUtils();
  ProfileDataModel? profile;
  bool isLoggingOut = false;

  SupportProvider() {
    _initialize();
  }

  void _initialize() async {
    supportHelpCenterModel = supportOptions;
    await fetchProfile();
  }

  Future<void> onSupportOptionTap(SupportOptionModel option) async {
    final userId = await _storage.getString(PrefKeys.userId);

    switch (option.type) {
      case 'faq':
        NavigatorService.pushNamed(AppRoutes.faqScreen);
        break;
      case 'chat':
        FreshChatService.instance.showConversations(
          externalId: userId,
          firstName: profile?.name,
          email: profile?.email,
        );
        // NavigatorService.pushNamed(AppRoutes.chatSrc);
        break;
      case 'ticket':
        NavigatorService.pushNamed(AppRoutes.raiseTicketSrc);
        break;
    }
  }

  Future<void> fetchProfile() async {
    notifyListeners();
    try {
      final result = await _repository.getProfile();
      profile = result;
    } catch (e) {
    } finally {
      notifyListeners();
    }
  }

  Future<void> onLogoutPressed(context) async {
    isLoggingOut = true;
    notifyListeners();

    try {
      await AppSessionService().logoutUser();
    } catch (e) {
    } finally {
      isLoggingOut = false;
      notifyListeners();
    }
  }
}


dynamic supportOptions = SupportHelpCenterModel(
  supportOptions: [
    SupportOptionModel(
      id: '1',
      title: 'Frequently Asked Questions',
      subtitle: 'Quick answers to common questions',
      icon: ImageConstant.imgQuestionmark,
      backgroundColor: Color(0xFFFBBF24),
      type: 'faq',
    ),
    SupportOptionModel(
      id: '2',
      title: 'Live Chat Support',
      subtitle: 'Talk to a support team member in real-time',
      icon: ImageConstant.imgDiv,
      backgroundColor: Color(0xFF059669),
      type: 'chat',
    ),
    SupportOptionModel(
      id: '3',
      title: 'Raise a Concern',
      subtitle: 'Submit a query and we\'ll get back to you shortly',
      icon: ImageConstant.imgHeadset,
      backgroundColor: Color(0xFF7C3AED),
      type: 'ticket',
    ),
  ],
);