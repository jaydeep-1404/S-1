class CreateRatingPayload {
  final String? customerId;
  final String? tourId;
  final String? rating;
  final String? comments;
  final String? image;

  CreateRatingPayload({
    this.customerId,
    this.tourId,
    this.rating,
    this.comments,
    this.image,
  });

  Map<String, dynamic> toJson() {
    return {
      "customer_id": customerId,
      "tour_id": tourId,
      "rating": rating,
      "comments": comments,
      "image": image,
    };
  }
}


// class CreateRatingPayload {
//   final String customerId;
//   final String tourId;
//   final int rating;
//   final String comments;
//
//   CreateRatingPayload({
//     required this.customerId,
//     required this.tourId,
//     required this.rating,
//     required this.comments,
//   });
//
//   Map<String, dynamic> toJson() {
//     return {
//       "customer_id": customerId,
//       "tour_id": tourId,
//       "rating": rating,
//       "comments": comments,
//     };
//   }
// }
