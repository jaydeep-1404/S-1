import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/models/responces/logout_response.dart';

class LogoutApiRepository {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<LogoutResponseModel> callLogoutApi() async {
    final token = await _storage.getString(PrefKeys.accessToken);
    final deviceId = await _storage.getString(PrefKeys.deviceId);

    try {
      final response = await _apiService.post<LogoutResponseModel>(
        ApiEndpoints.logoutUrl,
        headers: {
          "deviceid": deviceId,
          'Authorization': 'Bearer $token',
        },
        fromJsonT: (json) => LogoutResponseModel.fromJson(json as Map<String, dynamic>),
      );

      final res = response.data!;
      return res;
    } catch (e) {
      throw Exception('logout failed: $e');
    }
  }
}
