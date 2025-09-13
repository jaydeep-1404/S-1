
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:sufalamtech_s_application_2/core/api/response_wrapper.dart';
import 'package:sufalamtech_s_application_2/core/consts/api_consts.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/app_session_service.dart';

import '../extensions/common_extensions.dart';

/// --- API Service Singleton ---
class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  late Dio _dio;

  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {},
      ),
    );

    (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient client) {
      client.badCertificateCallback = (_, __, ___) => true;
      return client;
    };
  }

  Future<BaseApiResponse<T>> get<T>(
      String path, {
        required T Function(Object? json) fromJsonT,
        Map<String, dynamic>? queryParams,
        Map<String, dynamic>? headers,
      }) async {
    return _request<T>(
      path: path,
      apiType: APIType.get,
      queryParams: queryParams,
      headers: headers,
      fromJsonT: fromJsonT,
    );
  }

  Future<BaseApiResponse<T>> post<T>(
      String path, {
        required T Function(Object? json) fromJsonT,
        dynamic data,
        Map<String, dynamic>? headers,
      }) async {
    return _request<T>(
      path: path,
      apiType: APIType.post,
      data: data,
      headers: headers,
      fromJsonT: fromJsonT,
    );
  }

  Future<BaseApiResponse<T>> put<T>(
      String path, {
        required T Function(Object? json) fromJsonT,
        dynamic data,
        Map<String, dynamic>? headers,
      }) async {
    return _request<T>(
      path: path,
      apiType: APIType.put,
      data: data,
      headers: headers,
      fromJsonT: fromJsonT,
    );
  }

  Future<BaseApiResponse<T>> delete<T>(
      String path, {
        required T Function(Object? json) fromJsonT,
        Map<String, dynamic>? headers,
      }) async {
    return _request<T>(
      path: path,
      apiType: APIType.delete,
      headers: headers,
      fromJsonT: fromJsonT,
    );
  }

  Future<BaseApiResponse<T>> uploadFile<T>({
    required String path,
    required File file,
    required T Function(Object? json) fromJsonT,
    Map<String, dynamic>? additionalData, // optional extra fields
    Map<String, dynamic>? headers, // pass custom headers here
  }) async {
    try {
      final fileName = file.path.split('/').last;

      FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(file.path, filename: fileName),
        if (additionalData != null) ...additionalData,
      });

      // Merge Content-Type header with any custom headers
      final finalHeaders = {
        'Content-Type': 'multipart/form-data',
        if (headers != null) ...headers,
      };

      return await post<T>(
        path,
        data: formData,
        headers: finalHeaders,
        fromJsonT: fromJsonT,
      );
    } catch (e) {
      throw Exception("File upload failed: $e");
    }
  }

  Future<BaseApiResponse<T>> _request<T>({
    required String path,
    required APIType apiType,
    required T Function(Object? json) fromJsonT,
    Map<String, dynamic>? queryParams,
    dynamic data,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final options = Options(method: apiType.method, headers: headers ?? {});
      final responseRaw = await _dio.request(
        path,
        data: data,
        queryParameters: queryParams,
        options: options,
      );

      final response = StatusCodeHandler.logStatusCode(responseRaw);

      final parsedResponse = BaseApiResponse<T>.fromJson(
        response.data,
        fromJsonT,
      );

      return parsedResponse;

    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final errorData = e.response!.data;
        String backendMessage = "";

        try {
          if (errorData is Map<String, dynamic>) {
            if (errorData['message'] != null) {
              backendMessage = errorData['message'];
            }

            final errorCodeStr = errorData['error_code'] as String?;
            final tokenError = TokenErrorExtension.fromString(errorCodeStr);

            if (tokenError == TokenError.INVALID_TOKEN || tokenError == TokenError.INVALID_TOKEN_FORMAT) {
              await AppSessionService().logoutUser(sessionExpireToast: true);
              log("LOGOUT → Token error detected: ${errorCodeStr} at API: ${e.requestOptions.path}");
            }
          } else if (errorData is String) {
            backendMessage = errorData;
          }

        } catch (_) {}
        throw Exception(backendMessage);
      }

      throw Exception(e.message);
    } catch (e) {
      log('Unknown exception: $e');
      throw Exception(e.toString());
    }
  }

}


class StatusCodeHandler {
  /// Accepts whole response, logs status info, and returns it back
  static Response logStatusCode(Response response) {
    final statusCode = response.statusCode ?? 0;
    if (statusCode >= 200 && statusCode < 300) {
      // log("✅ SUCCESS [$statusCode] → ${response.requestOptions.uri}");
    } else if (statusCode >= 300 && statusCode < 400) {
      // log("↪️ REDIRECT [$statusCode] → ${response.requestOptions.uri}");
    } else if (statusCode >= 500) {
      // log("🔥 SERVER ERROR [$statusCode] → ${response.requestOptions.uri}");
    } else {
      // log("ℹ️ UNKNOWN STATUS [$statusCode] → ${response.requestOptions.uri}");
    }

    return response;
  }
}
