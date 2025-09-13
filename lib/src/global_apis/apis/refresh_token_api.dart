
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/src/Global_apis/models/responces/refresh_token_response.dart';
import '../../../core/consts/api_consts.dart';
import '../../../core/enums/common_enums.dart';
import '../../../core/services/app_session_service.dart';
import '../../../core/services/local_storage_service.dart';

class TokenRepository {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  /// Call refresh token API and parse the response into RefreshTokenData
  Future<RefreshTokenResponseModel> refreshToken() async {
    final refreshToken = await _storage.getString(PrefKeys.refreshToken);
    final deviceId = await _storage.getString(PrefKeys.deviceId);

    try {
      final response = await _apiService.post<RefreshTokenResponseModel>(
        ApiEndpoints.refreshTokenUrl,
        headers: {
          "deviceid": deviceId,
        },
        data: {
          "refresh_token": refreshToken,
        },
        fromJsonT: (json) => RefreshTokenResponseModel.fromJson(json as Map<String, dynamic>),
      );

      final res = response.data!;


      await _storage.setString(PrefKeys.userId, res.user?.id ?? "");
      await _storage.setString(PrefKeys.accessToken, res.accessToken ?? "");
      await _storage.setBool(PrefKeys.isLoggedIn, true);
      await AppSessionService().init();
      print("TOKEN REFRESH :- DONE");
      return res;
    } catch (e) {
      throw Exception('Refresh token failed: $e');
    }
  }
}

