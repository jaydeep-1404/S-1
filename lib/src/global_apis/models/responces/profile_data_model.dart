class ProfileDataModel {
  String? id;
  String? name;
  String? email;
  String? phone;
  String? countryCode;
  DateTime? createdAt;
  String? createdBy;
  DateTime? lastModifiedAt;
  String? lastModifiedBy;
  DateTime? deletedAt;
  String? deletedBy;
  String? status;
  int? version;

  ProfileDataModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.countryCode,
    this.createdAt,
    this.createdBy,
    this.lastModifiedAt,
    this.lastModifiedBy,
    this.deletedAt,
    this.deletedBy,
    this.status,
    this.version,
  });

  factory ProfileDataModel.fromJson(Map<String, dynamic> json) {
    return ProfileDataModel(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      phone: json['phone'] ?? "",
      countryCode: json['country_code'] ?? "",
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
      createdBy: json['created_by'] ?? "",
      lastModifiedAt: json['last_modified_at'] != null ? DateTime.tryParse(json['last_modified_at']) : null,
      lastModifiedBy: json['last_modified_by'],
      deletedAt: json['deleted_at'] != null ? DateTime.tryParse(json['deleted_at']) : null,
      deletedBy: json['deleted_by'] ?? "",
      status: json['status'] ?? "",
      version: json['version'] ?? "",
    );
  }
}
