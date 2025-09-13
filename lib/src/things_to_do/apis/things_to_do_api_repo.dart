
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/model/rgt_data_model.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/model/things_model.dart';

class ThingsToDoApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<List<Todo>?> getThingsToDoList({
    String? type,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final queryParams = {
        if (type != null && type.isNotEmpty)'where[todo_type]': type,
      };

      final response = await _apiService.get<List<Todo>>(
        ApiEndpoints.getThingsToDoListUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: queryParams,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((e) => Todo.fromJson(e)).toList();
          }
          return <Todo>[];
        },
      );

      final list = response.data ?? [];
      return list;
    } catch (e) {
      return null;
    }
  }

  Future<Todo?> getThingsToDoById(String id) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.get<Todo?>(
        "${ApiEndpoints.getThingsToDoListUrl}/$id",
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) {
          if (json is Map && json['data'] != null) {
            return Todo.fromJson(json['data']);
          }
          return null;
        },
      );

      return response.data;
    } catch (e) {
      return null;
    }
  }

  Future<RgtDataItemModel?> getFirstRgt() async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.get<RgtDataItemModel?>(
        ApiEndpoints.getRgtUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) {
          if (json is Map<String, dynamic>) {
            return RgtDataItemModel.fromJson(json);
          }
          return null;
        },
      );

      return response.data;
    } catch (e) {
      return null;
    }
  }


}