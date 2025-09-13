class TriviaItemModel {
  final String id;
  final String question;
  final String answer;

  TriviaItemModel({
    required this.id,
    required this.question,
    required this.answer,
  });

  /// Create an instance from JSON
  factory TriviaItemModel.fromJson(Map<String, dynamic> json) {
    return TriviaItemModel(
      id: json['id'] ?? '',
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
    );
  }
}