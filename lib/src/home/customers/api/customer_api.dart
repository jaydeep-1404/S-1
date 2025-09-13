
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import '../model/customer_model.dart';

class CustomerApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  /// get packages
  Future<List<CustomerListItemModel>> getAllTrips({
    required int page,
    required int itemsPerPage,
    String? searchQuery,
    PackageStatus? status,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final queryParams = {
        'page': page,
        'items_per_page': itemsPerPage,
        if (status != null) 'where[package_status]': status.value,
        if (searchQuery != null && searchQuery.isNotEmpty) 'search': searchQuery,
      };

      final response = await _apiService.get<List<CustomerListItemModel>>(
        ApiEndpoints.getAllCustomerVisePackagesUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: queryParams,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((item) => CustomerListItemModel.fromJson(item)).toList();
          }
          return <CustomerListItemModel>[];
        },
      );

      return response.data ?? [];
    } catch (e) {
      return [];
    }
  }
}