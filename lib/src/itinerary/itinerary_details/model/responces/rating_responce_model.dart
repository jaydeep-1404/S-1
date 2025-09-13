class RatingData {
  final String? id;
  final String? customerId;
  final String? tourId;
  final String? customerName;
  final String? tourName;
  final String? rating; // Changed from int? to String? because API returns "good"
  final String? comments;
  final ImageObj? imageObj;
  final DateTime? createdAt;
  final dynamic createdBy;
  final DateTime? lastModifiedAt;
  final dynamic lastModifiedBy;
  final dynamic deletedAt;
  final dynamic deletedBy;
  final String? status;
  final int? version;

  RatingData({
    this.id,
    this.customerId,
    this.tourId,
    this.customerName,
    this.tourName,
    this.rating,
    this.comments,
    this.imageObj,
    this.createdAt,
    this.createdBy,
    this.lastModifiedAt,
    this.lastModifiedBy,
    this.deletedAt,
    this.deletedBy,
    this.status,
    this.version,
  });

  factory RatingData.fromJson(Map<String, dynamic> json) {
    return RatingData(
      id: json['id']?.toString(),
      customerId: json['customer_id']?.toString(),
      tourId: json['tour_id']?.toString(),
      customerName: json['customer_name']?.toString(),
      tourName: json['tour_name']?.toString(),
      rating: json['rating']?.toString(),
      comments: json['comments']?.toString(),
      imageObj: json['image_obj'] != null
          ? ImageObj.fromJson(json['image_obj'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
      createdBy: json['created_by'],
      lastModifiedAt: json['last_modified_at'] != null
          ? DateTime.tryParse(json['last_modified_at'].toString())
          : null,
      lastModifiedBy: json['last_modified_by'],
      deletedAt: json['deleted_at'],
      deletedBy: json['deleted_by'],
      status: json['status']?.toString(),
      version: json['version'] is int
          ? json['version']
          : int.tryParse(json['version']?.toString() ?? ''),
    );
  }
}

class ImageObj {
  final String? id;
  final String? fileUrl;

  ImageObj({this.id, this.fileUrl});

  factory ImageObj.fromJson(Map<String, dynamic> json) {
    return ImageObj(
      id: json['id']?.toString(),
      fileUrl: json['file_url']?.toString(),
    );
  }
}
