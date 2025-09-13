
class FaqRespDataModel {
  final String id;
  final String question;
  final String answer;
  final String type;
  bool isExpanded;

  FaqRespDataModel({
    this.id = "",
    this.question = "",
    this.answer = "",
    this.type = "",
    this.isExpanded = false,
  });

  factory FaqRespDataModel.fromJson(Map<String, dynamic> json) {
    return FaqRespDataModel(
      id: json['id'] ?? "",
      question: json['question'] ?? "",
      answer: json['answer'] ?? "",
      type: json['type'] ?? "",
    );
  }
}