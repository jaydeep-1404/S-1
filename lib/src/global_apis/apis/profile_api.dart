
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/models/responces/profile_data_model.dart';

class ProfileApiRepository {
  final _apiService = ApiService();
  final _storage = PrefUtils();

  Future<ProfileDataModel> getProfile() async {
    final token = await _storage.getString(PrefKeys.accessToken);
    final deviceId = await _storage.getString(PrefKeys.deviceId);
    final userId = await _storage.getString(PrefKeys.userId);

    try {
      final response = await _apiService.get<ProfileDataModel>(
        "${ApiEndpoints.getProfileUrl}/$userId",
        headers: {
          "deviceid": deviceId,
          'Authorization': 'Bearer $token',
        },
        fromJsonT: (json) => ProfileDataModel.fromJson(json as Map<String, dynamic>),
      );

      final res = response.data!;
      return res;
    } catch (e) {
      throw Exception('profile failed: $e');
    }
  }
}