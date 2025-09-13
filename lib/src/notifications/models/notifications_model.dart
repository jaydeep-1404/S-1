
class NotificationModel {
  final String? id;
  final String? userId;
  final String? title;
  final String? description;
  final String? pickUp;
  final String? dropOf;
  final String? event;
  final String? notification_type;
  final String? tour_id;
  final String? tour_name;
  final bool? isRead;
  final DateTime? createdAt;

  NotificationModel({
    this.id,
    this.userId,
    this.title,
    this.description,
    this.pickUp,
    this.dropOf,
    this.event,
    this.notification_type,
    this.tour_id,
    this.tour_name,
    this.isRead,
    this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      pickUp: json['pick_up'] ?? '',
      dropOf: json['drop_off'] ?? '',
      event: json['event'] ?? '',
      notification_type: json['notification_type'] ?? '',
      tour_id: json['tour_id'] ?? '',
      tour_name: json['tour_name'] ?? '',
      isRead: json['is_read'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
