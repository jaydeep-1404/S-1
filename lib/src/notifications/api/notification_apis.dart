
import 'package:sufalamtech_s_application_2/src/notifications/models/notification_update_response_model.dart';
import 'package:sufalamtech_s_application_2/src/notifications/models/notifications_model.dart';

import '../../../core/api/dio_api_service.dart';
import '../../../core/consts/api_consts.dart';
import '../../../core/enums/common_enums.dart';
import '../../../core/services/local_storage_service.dart';

class NotificationApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<List<NotificationModel>> getNotifications({required int page, required int itemsPerPage,}) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final resp = await _apiService.get<List<NotificationModel>>(
        ApiEndpoints.getAllNotificationUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: {
          'page': page,
          'items_per_page': itemsPerPage,
        },
        fromJsonT: (json) {
          if (json is List) {
            return json.map((item) => NotificationModel.fromJson(item)).toList();
          }
          return <NotificationModel>[];
        },
      );

      return resp.data ?? [];
    } catch (e) {
      return [];
    }
  }


  Future<UpdateNotificationResponse?> updateNotification({
    required String id,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final resp = await _apiService.put<UpdateNotificationResponse>(
        '${ApiEndpoints.getAllNotificationUrl}/$id',
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) => UpdateNotificationResponse.fromJson(json as Map<String, dynamic>),
      );

      if (resp.data != null) {
        return resp.data;
      }
      return null;
    } catch (e) {
      return null;
    }
  }


}