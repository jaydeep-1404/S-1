
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/model/tour_guide_model.dart';

import '../../../../core/consts/api_consts.dart';

class TourGuideApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<TourGuideItemModel?> getTourGuideFirstItem({
   String? title,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final queryParams = {
        if (title != null && title.isNotEmpty)'where[title]': title,
      };

      final response = await _apiService.get<List<TourGuideItemModel>>(
        ApiEndpoints.getTourGuideListUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: queryParams,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((e) => TourGuideItemModel.fromJson(e)).toList();
          }
          return <TourGuideItemModel>[];
        },
      );

      final list = response.data ?? [];
      return list.isNotEmpty ? list.first : null;
    } catch (e) {
      return null;
    }
  }

}