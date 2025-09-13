
class RaiseTicketModel {
  RaiseTicketModel({
    this.subject,
    this.message,
    this.email,
    this.phone,
    this.attachedFile,
    this.id,
  });

  String? subject;
  String? message;
  String? email;
  String? phone;
  String? attachedFile;
  String? id;

  RaiseTicketModel copyWith({
    String? subject,
    String? message,
    String? email,
    String? phone,
    String? attachedFile,
    String? id,
  }) {
    return RaiseTicketModel(
      subject: subject ?? this.subject,
      message: message ?? this.message,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      attachedFile: attachedFile ?? this.attachedFile,
      id: id ?? this.id,
    );
  }
}
