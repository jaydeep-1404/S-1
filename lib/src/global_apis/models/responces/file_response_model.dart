class UploadedFile {
  final String? id;
  final String? fileSize;
  final String? fileType;
  final String? name;
  final String? displayName;
  final String? filePath;
  final String? fileUrl;
  final DateTime? createdAt;
  final String? createdBy;
  final DateTime? lastModifiedAt;
  final String? lastModifiedBy;
  final String? status;
  final int? version;

  UploadedFile({
    this.id,
    this.fileSize,
    this.fileType,
    this.name,
    this.displayName,
    this.filePath,
    this.fileUrl,
    this.createdAt,
    this.createdBy,
    this.lastModifiedAt,
    this.lastModifiedBy,
    this.status,
    this.version,
  });

  factory UploadedFile.fromJson(Map<String, dynamic> json) {
    return UploadedFile(
      id: json['id'],
      fileSize: json['file_size'],
      fileType: json['file_type'],
      name: json['name'],
      displayName: json['display_name'],
      filePath: json['file_path'],
      fileUrl: json['file_url'],
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
      createdBy: json['created_by'],
      lastModifiedAt: json['last_modified_at'] != null ? DateTime.tryParse(json['last_modified_at']) : null,
      lastModifiedBy: json['last_modified_by'],
      status: json['status'],
      version: json['version'],
    );
  }
}
