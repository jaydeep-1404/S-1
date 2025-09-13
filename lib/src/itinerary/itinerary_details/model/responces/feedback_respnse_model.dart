class FeedbackResponseModel {
  final String id;
  final String userId;
  final String tourId;
  final String customerName;
  final String tourName;
  final String description;
  final DateTime createdAt;
  final String? createdBy;
  final DateTime lastModifiedAt;
  final String? lastModifiedBy;
  final DateTime? deletedAt;
  final String? deletedBy;
  final String status;
  final int version;

  FeedbackResponseModel({
    required this.id,
    required this.userId,
    required this.tourId,
    required this.customerName,
    required this.tourName,
    required this.description,
    required this.createdAt,
    this.createdBy,
    required this.lastModifiedAt,
    this.lastModifiedBy,
    this.deletedAt,
    this.deletedBy,
    required this.status,
    required this.version,
  });

  factory FeedbackResponseModel.fromJson(Map<String, dynamic> json) {
    return FeedbackResponseModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      tourId: json['tour_id'] as String,
      customerName: json['customer_name'] as String,
      tourName: json['tour_name'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      createdBy: json['created_by'] as String?,
      lastModifiedAt: DateTime.parse(json['last_modified_at'] as String),
      lastModifiedBy: json['last_modified_by'] as String?,
      deletedAt: json['deleted_at'] != null ? DateTime.tryParse(json['deleted_at']) : null,
      deletedBy: json['deleted_by'] as String?,
      status: json['status'] as String,
      version: json['version'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'tour_id': tourId,
    'customer_name': customerName,
    'tour_name': tourName,
    'description': description,
    'created_at': createdAt.toIso8601String(),
    'created_by': createdBy,
    'last_modified_at': lastModifiedAt.toIso8601String(),
    'last_modified_by': lastModifiedBy,
    'deleted_at': deletedAt?.toIso8601String(),
    'deleted_by': deletedBy,
    'status': status,
    'version': version,
  };
}
