
class AuthenticationModel {
  AuthenticationModel({
    this.countryCode,
    this.phoneNumber,
    this.isPhoneFocused,
    this.referenceCode,
    this.isReferenceFocused,
    this.timer,
    this.otpDigits,
  }) {
    countryCode = countryCode ?? '+91';
    phoneNumber = phoneNumber ?? '';
    isPhoneFocused = isPhoneFocused ?? false;
    referenceCode = referenceCode ?? '';
    isReferenceFocused = isReferenceFocused ?? false;
    timer = timer ?? 30;
    otpDigits = otpDigits;
  }

  String? countryCode;
  String? phoneNumber;
  bool? isPhoneFocused;

  String? referenceCode;
  bool? isReferenceFocused;

  int? timer;
  String? otpDigits;

  AuthenticationModel copyWith({
    String? countryCode,
    String? phoneNumber,
    bool? isPhoneFocused,
    String? referenceCode,
    bool? isReferenceFocused,
    int? timer,
    String? otpDigits,
  }) {
    return AuthenticationModel(
      countryCode: countryCode ?? this.countryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isPhoneFocused: isPhoneFocused ?? this.isPhoneFocused,
      referenceCode: referenceCode ?? this.referenceCode,
      isReferenceFocused: isReferenceFocused ?? this.isReferenceFocused,
      timer: timer ?? this.timer,
    );
  }
}