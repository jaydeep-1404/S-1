
class SendOtpPayload {
  final String? phone;
  final String? countryCode;
  final String? type;

  SendOtpPayload({
    required this.phone,
    required this.countryCode,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      "phone": phone ?? "",
      "country_code": countryCode ?? "",
      "type": type ?? "",
    };
  }
}


class VerifyOtpPayload {
  final String? countryCode;
  final String? phone;
  final String? otp;

  VerifyOtpPayload({
    required this.countryCode,
    required this.phone,
    required this.otp,
  });

  Map<String, dynamic> toJson() {
    return {
      "country_code": countryCode ?? "",
      "phone": phone ?? "",
      "otp": otp ?? "",
    };
  }
}