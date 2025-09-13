class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String countryCode;
  final String role_id;
  final String role;
  final String status;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.countryCode,
    required this.role_id,
    required this.role,
    required this.status,
  });

  factory UserModel.fromJson(Map<String, dynamic>? json) {
    return UserModel(
      id: json?['id']?.toString() ?? "",
      name: json?['name']?.toString() ?? "",
      email: json?['email']?.toString() ?? "",
      phone: json?['phone']?.toString() ?? "",
      countryCode: json?['country_code']?.toString() ?? "",
      role_id: json?['role_id']?.toString() ?? "",
      role: json?['role']?.toString() ?? "",
      status: json?['status']?.toString() ?? "",
    );
  }
}

class VerifyOtpResponse {
  final UserModel user;
  final String accessToken;
  final String refreshToken;

  VerifyOtpResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory VerifyOtpResponse.fromJson(Map<String, dynamic>? json) {
    return VerifyOtpResponse(
      user: UserModel.fromJson(json?['user'] as Map<String, dynamic>?),
      accessToken: json?['access_token']?.toString() ?? "",
      refreshToken: json?['refresh_token']?.toString() ?? "",
    );
  }
}
