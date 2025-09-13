class SubmitFeedbackPayload {
  final String userId;
  final String tourId;
  final String description;

  SubmitFeedbackPayload({
    required this.userId,
    required this.tourId,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      "user_id": userId,
      "tour_id": tourId,
      "description": description,
    };
  }
}
