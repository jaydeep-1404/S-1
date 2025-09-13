
class OtpData {
  final String? message;

  OtpData({this.message});

  factory OtpData.fromJson(Map<String, dynamic>? json) {
    if (json == null) return OtpData();
    return OtpData(
      message: json['message']?.toString(),
    );
  }

}
