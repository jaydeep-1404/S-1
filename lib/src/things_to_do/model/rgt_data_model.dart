
class RgtDataItemModel {
  final String? id;
  final String? countryCode;
  final String? phone;
  final DateTime? createdAt;

  RgtDataItemModel({
    this.id,
    this.countryCode,
    this.phone,
    this.createdAt,
  });

  // From JSON
  factory RgtDataItemModel.fromJson(Map<String, dynamic> json) {
    return RgtDataItemModel(
      id: json['id'] as String?,
      countryCode: json['country_code'] as String?,
      phone: json['phone'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }
}
