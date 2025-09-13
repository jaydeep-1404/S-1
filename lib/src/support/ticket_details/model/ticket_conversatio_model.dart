class TicketConversationModel {
  final String body;
  final String bodyText;
  final int id;
  final bool incoming;
  final bool private;
  final int userId;
  final String supportEmail;
  final int source;
  final int category;
  final List<String> toEmails;
  final String fromEmail;
  final List<String> ccEmails;
  final List<String> bccEmails;
  final String? createdAt;
  final String? updatedAt;
  final String? lastEditedAt;
  final int? lastEditedUserId;
  final List<dynamic> attachments;
  final bool autoResponse;
  final int ticketId;

  TicketConversationModel({
    required this.body,
    required this.bodyText,
    required this.id,
    required this.incoming,
    required this.private,
    required this.userId,
    required this.supportEmail,
    required this.source,
    required this.category,
    required this.toEmails,
    required this.fromEmail,
    required this.ccEmails,
    required this.bccEmails,
    this.createdAt,
    this.updatedAt,
    this.lastEditedAt,
    this.lastEditedUserId,
    required this.attachments,
    required this.autoResponse,
    required this.ticketId,
  });

  factory TicketConversationModel.fromJson(Map<String, dynamic> json) {
    return TicketConversationModel(
      body: json['body'] ?? '',
      bodyText: json['body_text'] ?? '',
      id: json['id'] ?? 0,
      incoming: json['incoming'] ?? false,
      private: json['private'] ?? false,
      userId: json['user_id'] ?? 0,
      supportEmail: json['support_email'] ?? '',
      source: json['source'] ?? 0,
      category: json['category'] ?? 0,
      toEmails: (json['to_emails'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      fromEmail: json['from_email'] ?? '',
      ccEmails: (json['cc_emails'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      bccEmails: (json['bcc_emails'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      lastEditedAt: json['last_edited_at'],
      lastEditedUserId: json['last_edited_user_id'],
      attachments: json['attachments'] ?? [],
      autoResponse: json['auto_response'] ?? false,
      ticketId: json['ticket_id'] ?? 0,
    );
  }
}
