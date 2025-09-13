
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/model/faq_model.dart';

class FaqApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<List<FaqRespDataModel>> getAllFaqs({
    required int page,
    required int itemsPerPage,
    String? searchQuery,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final queryParams = {
        'page': page,
        'items_per_page': itemsPerPage,
        if (searchQuery != null && searchQuery.trim().isNotEmpty) 'where[question]': searchQuery.trim(),
      };

      final response = await _apiService.get<List<FaqRespDataModel>>(
        ApiEndpoints.getAllFaqsUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: queryParams,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((item) => FaqRespDataModel.fromJson(item)).toList();
          }
          return <FaqRespDataModel>[];
        },
      );

      return response.data ?? [];
    } catch (e) {
      return [];
    }
  }
}