
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';

extension UserTypeExtensions on UserType? {
  bool get isAgent => this == UserType.agent;
  bool get isCustomer => this == UserType.customer;
}

extension TokenErrorExtension on TokenError {
  static TokenError? fromString(String? value) {
    switch (value) {
      case 'INVALID_TOKEN_FORMAT':
        return TokenError.INVALID_TOKEN_FORMAT;
      case 'INVALID_TOKEN':
        return TokenError.INVALID_TOKEN;
      default:
        return null;
    }
  }

  String get value {
    switch (this) {
      case TokenError.INVALID_TOKEN_FORMAT:
        return 'INVALID_TOKEN_FORMAT';
      case TokenError.INVALID_TOKEN:
        return 'INVALID_TOKEN';
    }
  }
}
