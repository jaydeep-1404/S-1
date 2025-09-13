
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/model/activity_model.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/model/agent_services_model.dart';
import '../model/trivia_item_model.dart';

class HomeApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<AgentPackagesStatsModel?> getAgentStats() async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final response = await _apiService.get<AgentPackagesStatsModel>(
        '${ApiEndpoints.getAgentStatsUrl}',
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) => AgentPackagesStatsModel.fromJson(json as Map<String, dynamic>),
      );

      if (response.data != null) {
        return response.data;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<List<TriviaItemModel>> getBanners({
    String? search
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final params = {
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      };

      final response = await _apiService.get<List<TriviaItemModel>>(
        ApiEndpoints.getCustomerTriviaUrl,
        queryParams: params,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) {
          if (json is List) {
            return json.map((item) => TriviaItemModel.fromJson(item)).toList();
          }
          return <TriviaItemModel>[];
        },
      );

      return response.data ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<ServicesDataModel>> getServices({
    required int page,
    required int itemsPerPage,
    String? search,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final queryParams = {
        'page': page,
        'items_per_page': itemsPerPage,
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      };

      final response = await _apiService.get<List<ServicesDataModel>>(
        ApiEndpoints.getAllServicesUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: queryParams,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((item) => ServicesDataModel.fromJson(item)).toList();
          }
          return <ServicesDataModel>[];
        },
      );

      return response.data ?? [];
    } catch (e) {
      return [];
    }
  }
}