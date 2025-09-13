class RefreshTokenUserModel {
  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? countryCode;
  final String? status;

  RefreshTokenUserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.countryCode,
    this.status,
  });

  factory RefreshTokenUserModel.fromJson(Map<String, dynamic>? json) {
    return RefreshTokenUserModel(
      id: json?['id']?.toString() ?? "",
      name: json?['name']?.toString() ?? "",
      email: json?['email']?.toString() ?? "",
      phone: json?['phone']?.toString() ?? "",
      countryCode: json?['country_code']?.toString() ?? "",
      status: json?['status']?.toString() ?? "",
    );
  }
}

class RefreshTokenResponseModel {
  final RefreshTokenUserModel? user;
  final String? accessToken;

  RefreshTokenResponseModel({
    this.user,
    this.accessToken,
  });

  factory RefreshTokenResponseModel.fromJson(Map<String, dynamic>? json) {
    return RefreshTokenResponseModel(
      user: RefreshTokenUserModel.fromJson(json?['user'] as Map<String, dynamic>?),
      accessToken: json?['access_token']?.toString() ?? "",
    );
  }
}
