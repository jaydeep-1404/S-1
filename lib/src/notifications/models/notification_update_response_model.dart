class UpdateNotificationResponse {
  final String? id;
  final String? userId;
  final String? title;
  final String? description;
  final String? pickUp;
  final String? dropOf;
  final bool? isRead;
  final DateTime? createdAt;

  UpdateNotificationResponse({
    this.id,
    this.userId,
    this.title,
    this.description,
    this.pickUp,
    this.dropOf,
    this.isRead,
    this.createdAt,
  });

  factory UpdateNotificationResponse.fromJson(Map<String, dynamic> json) {
    return UpdateNotificationResponse(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      pickUp: json['pick_up'] ?? '',
      dropOf: json['drop_off'] ?? '',
      isRead: json['is_read'] ?? false,
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
    );
  }
}
