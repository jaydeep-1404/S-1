
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/login/models/responces/login_resp.dart';
import 'package:sufalamtech_s_application_2/widgets/toasts.dart';
import 'package:toastification/toastification.dart';
import '../models/payloads/sign_in_payloads.dart';
import '../models/responces/send_otp_response.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<OtpData> sendOtp(SendOtpPayload model) async {
    try {
      final response = await _apiService.post<OtpData>(
        ApiEndpoints.loginUrl,
        data: model.toJson(),
        fromJsonT: (json) => OtpData.fromJson(json as Map<String, dynamic>),
      );

      callToastApiMsg(response.message, state: ToastificationType.success);
      return response.data!;
    } catch (e) {
      callToastApiMsg(e.toString(), state: ToastificationType.error);
      throw Exception('Send OTP failed: $e');
    }
  }


  Future<VerifyOtpResponse> verifyOtp(VerifyOtpPayload model) async {
    try {
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.post<VerifyOtpResponse>(
        ApiEndpoints.authVerifyUrl,
        headers: {
          "deviceid": deviceId,
        },
        data: model.toJson(),
        fromJsonT: (json) => VerifyOtpResponse.fromJson(json as Map<String, dynamic>?),
      );

      callToastApiMsg(response.message, state: ToastificationType.success);
      return response.data!;
    } catch (e) {
      callToastApiMsg(e.toString(), state: ToastificationType.error);
      throw Exception('Verify OTP failed: $e');
    }
  }
}
