
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/documents/models/doc_items_model.dart';

class DocumentsApiRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<List<DocumentsItemModel>> getDocs({
    required int page,
    required int itemsPerPage,
    String? search,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final params = {
        'page': page,
        'items_per_page': itemsPerPage,
        if (search != null && search.isNotEmpty) 'search': search,
      };

      final resp = await _apiService.get<List<DocumentsItemModel>>(
        ApiEndpoints.getAllDocsUrl,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        queryParams: params,
        fromJsonT: (json) {
          if (json is List) {
            return json.map((i) => DocumentsItemModel.fromJson(i)).toList();
          }
          return <DocumentsItemModel>[];
        },
      );

      return resp.data ?? [];
    } catch (e) {
      return [];
    }
  }
}