class DocumentsItemModel {
  final String? id;
  final String? displayName;
  final String? fileType;
  final String? fileUrl;
  final DateTime? tourDate;
  final String? event;

  DocumentsItemModel({
    this.id,
    this.displayName,
    this.fileType,
    this.fileUrl,
    this.tourDate,
    this.event,
  });

  factory DocumentsItemModel.fromJson(Map<String, dynamic> json) {
    return DocumentsItemModel(
      id: json['id'] ?? "",
      displayName: json['display_name'] ?? "",
      fileType: json['file_type'] ?? "",
      fileUrl: json['file_url'] ?? "",
      tourDate: json['tour_date'] != null ? DateTime.tryParse(json['tour_date']) : null,
      event: json['event'] ?? "",
    );
  }
}
