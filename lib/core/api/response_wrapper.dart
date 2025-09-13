class BaseApiResponse<T> {
  final bool success;
  final String? message;
  final String? errorCode;
  final T? data;

  BaseApiResponse({
    required this.success,
    this.message,
    this.errorCode,
    this.data,
  });

  factory BaseApiResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object? json) fromJsonT,
      ) {
    return BaseApiResponse(
      success: json['success'] ?? false,
      message: json['message'] as String?,
      errorCode: json['error_code'] as String?,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }
}