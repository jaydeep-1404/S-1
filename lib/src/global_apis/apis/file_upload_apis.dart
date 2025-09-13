import 'dart:io';
import 'package:dio/dio.dart';
import 'package:sufalamtech_s_application_2/core/api/dio_api_service.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/local_storage_service.dart';
import 'package:sufalamtech_s_application_2/src/Global_apis/models/responces/file_response_model.dart';
import '../../../core/api/response_wrapper.dart';

class FileUploadRepo {
  final ApiService _apiService = ApiService();
  final PrefUtils _storage = PrefUtils();

  Future<BaseApiResponse<UploadedFile>> uploadFile({
    required File file,
  }) async {
    try {
      final token = await _storage.getString(PrefKeys.accessToken);
      final deviceId = await _storage.getString(PrefKeys.deviceId);

      final fileName = file.path.split('/').last;

      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(file.path, filename: fileName),
      });

      return await _apiService.post<UploadedFile>(
        ApiEndpoints.fileUploadUrl,
        data: formData,
        headers: {
          'Authorization': 'Bearer $token',
          'deviceid': deviceId,
        },
        fromJsonT: (json) => UploadedFile.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      throw Exception("File upload failed: $e");
    }
  }
}