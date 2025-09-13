class SupportTicketsModel {
  final int id;
  final String subject;
  final String description;
  final String description_text;
  final String type;
  final int priority;
  final int status;
  final int requesterId;
  final int? responderId;
  final int companyId;
  final int productId;
  final int emailConfigId;
  final String dueBy;
  final String frDueBy;
  final String createdAt;
  final String updatedAt;
  final int sentimentScore;
  final int initialSentimentScore;
  final bool frEscalated;
  final bool spam;
  final bool isEscalated;
  final int source;
  final String associationType;
  final String supportEmail;
  final List<String> ccEmails;
  final List<String> fwdEmails;
  final List<String> replyCcEmails;
  final List<String> ticketCcEmails;
  final List<String> ticketBccEmails;
  final List<String> tags;
  final Map<String, dynamic> customFields;
  final List<SupportTicketAttachmentsModel> attachments;

  SupportTicketsModel({
    required this.id,
    required this.subject,
    required this.description,
    required this.description_text,
    required this.type,
    required this.priority,
    required this.status,
    required this.requesterId,
    this.responderId,
    required this.companyId,
    required this.productId,
    required this.emailConfigId,
    required this.dueBy,
    required this.frDueBy,
    required this.createdAt,
    required this.updatedAt,
    required this.sentimentScore,
    required this.initialSentimentScore,
    required this.frEscalated,
    required this.spam,
    required this.isEscalated,
    required this.source,
    required this.associationType,
    required this.supportEmail,
    required this.ccEmails,
    required this.fwdEmails,
    required this.replyCcEmails,
    required this.ticketCcEmails,
    required this.ticketBccEmails,
    required this.tags,
    required this.customFields,
    required this.attachments,

  });

  factory SupportTicketsModel.fromJson(Map<String, dynamic> json) {
    return SupportTicketsModel(
      id: json['id'] ?? 0,
      subject: json['subject'] ?? '',
      description: json['description'] ?? '',
      description_text: json['description_text'] ?? '',
      type: json['type'] ?? '',
      priority: json['priority'] ?? 0,
      status: json['status'] ?? 0,
      requesterId: json['requester_id'] ?? 0,
      responderId: json['responder_id'],
      companyId: json['company_id'] ?? 0,
      productId: json['product_id'] ?? 0,
      emailConfigId: json['email_config_id'] ?? 0,
      dueBy: json['due_by'] ?? '',
      frDueBy: json['fr_due_by'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      sentimentScore: json['sentiment_score'] ?? 0,
      initialSentimentScore: json['initial_sentiment_score'] ?? 0,
      frEscalated: json['fr_escalated'] ?? false,
      spam: json['spam'] ?? false,
      isEscalated: json['is_escalated'] ?? false,
      source: json['source'] ?? 0,
      associationType: json['association_type'] ?? '',
      supportEmail: json['support_email'] ?? '',
      ccEmails: (json['cc_emails'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      fwdEmails: (json['fwd_emails'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      replyCcEmails: (json['reply_cc_emails'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      ticketCcEmails: (json['ticket_cc_emails'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      ticketBccEmails: (json['ticket_bcc_emails'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      customFields: json['custom_fields'] as Map<String, dynamic>? ?? {},
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => SupportTicketAttachmentsModel.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class SupportTicketAttachmentsModel {
  final int id;
  final String contentType;
  final int size;
  final String name;
  final String attachmentUrl;
  final String createdAt;
  final String updatedAt;

  SupportTicketAttachmentsModel({
    required this.id,
    required this.contentType,
    required this.size,
    required this.name,
    required this.attachmentUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SupportTicketAttachmentsModel.fromJson(Map<String, dynamic> json) {
    return SupportTicketAttachmentsModel(
      id: json['id'] ?? 0,
      contentType: json['content_type'] ?? '',
      size: json['size'] ?? 0,
      name: json['name'] ?? '',
      attachmentUrl: json['attachment_url'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
