import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/global_apis/models/responces/device_id_response_model.dart';

class DeviceIdRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<DeviceIdResponse?> getDeviceId() async {
    final deviceId = await _storage.getString(PrefKeys.deviceId);
    if (deviceId != null && deviceId.isNotEmpty) {
      return DeviceIdResponse(
        deviceId: deviceId,
        os: await _storage.getString(PrefKeys.deviceOs),
        browser: await _storage.getString(PrefKeys.deviceBrowser),
      );
    }

    try {
      final response = await _apiService.post<DeviceIdResponse>(
        ApiEndpoints.authGetDeviceIdUrl,
        data: {
          "device_token": "sample_push_notification_token",
        },
        fromJsonT: (json) => DeviceIdResponse.fromJson(json as Map<String, dynamic>),
      );

      final res = response.data!;
      await _storage.setString(PrefKeys.deviceId, res.deviceId.toString());
      await _storage.setString(PrefKeys.deviceOs, res.os.toString());
      await _storage.setString(PrefKeys.deviceBrowser, res.browser.toString());
      print('Device ID: ${res.deviceId}');
      print('OS: ${res.os}');
      print('Browser: ${res.browser}');
      return res;
    } catch (e) {
      throw Exception('Failed to get device ID: $e');
    }
  }
}

