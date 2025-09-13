import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_apis.dart';
import '../../../../core/enums/common_enums.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../core/utils/navigator_service.dart';
import '../model/payloads/feedback_payload.dart';

class FeedbackProvider extends ChangeNotifier {
  final PackagesRepository _repository = PackagesRepository();

  String _description = '';
  bool _isLoading = false;

  String get description => _description;
  bool get isLoading => _isLoading;

  void setDescription(String text) {
    _description = text;
    notifyListeners();
  }

  Future<void> submitFeedback(String tourId) async {
    final userId = await PrefUtils().getString(PrefKeys.userId);

    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.submitFeedback(SubmitFeedbackPayload(
        userId: userId ?? "",
        tourId: tourId,
        description: _description,
      ));
      NavigatorService.goBack();
      clearData();
    } catch (e, s) {
      debugPrint('Error in create feedback: $e\n$s');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearData() {
    _description = '';
    _isLoading = false;
    notifyListeners();
  }
}