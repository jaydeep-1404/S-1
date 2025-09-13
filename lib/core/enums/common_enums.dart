
import 'package:flutter/material.dart';

enum Flavor { customer, agent, }

enum UserType { customer, agent }

enum TokenError {
  INVALID_TOKEN_FORMAT,
  INVALID_TOKEN,
}

enum SignInToggleType { mobileNumber, referenceCode }

enum ImageType { svg, png, network, networkSvg, file, unknown }

enum NetworkToastType {
  internetLost,
  reconnected,
  warning,
  success,
}

enum CustomButtonVariant {
  gradient,
  textOnly,
}

enum FeedbackOption { bad, good, veryGood }

/// --- API Method Types Enum ---
enum APIType {
  get('GET'),
  post('POST'),
  put('PUT'),
  delete('DELETE');

  final String method;
  const APIType(this.method);
}

enum PrefKeys {
  userId,
  userRole,
  userRoleId,
  userEmailId,
  accessToken,
  refreshToken,
  isLoggedIn,
  deviceId,
  deviceOs,
  deviceBrowser,
  lastTemperature,
  lastUpdatedTime,
}

enum PackageStatus {
  ongoing,
  upcoming,
  completed;

  /// Convert enum to API string value
  String get value {
    switch (this) {
      case PackageStatus.ongoing:
        return 'ongoing';
      case PackageStatus.upcoming:
        return 'upcoming';
      case PackageStatus.completed:
        return 'completed';
    }
  }

  /// Create enum from string value
  static PackageStatus? fromValue(String value) {
    switch (value.toLowerCase()) {
      case 'ongoing':
        return PackageStatus.ongoing;
      case 'upcoming':
        return PackageStatus.upcoming;
      case 'completed':
        return PackageStatus.completed;
      default:
        return null;
    }
  }

  Color get color {
    switch (this) {
      case PackageStatus.ongoing:
        return Colors.orange;
      case PackageStatus.upcoming:
        return Colors.blue;
      case PackageStatus.completed:
        return Colors.green;
    }
  }

  /// Get color directly from a string status
  static Color colorFromString(String value) {
    return fromValue(value)?.color ?? Colors.grey;
  }
}

enum TourType {
  hotel,
  transport,
  sightseeing;

  /// Convert enum to API string value
  String get value {
    switch (this) {
      case TourType.hotel:
        return 'hotel';
      case TourType.transport:
        return 'transport';
      case TourType.sightseeing:
        return 'sightseeing';
    }
  }

  /// Create enum from string value
  static TourType? fromValue(String value) {
    switch (value.toLowerCase()) {
      case 'hotel':
        return TourType.hotel;
      case 'transport':
        return TourType.transport;
      case 'sightseeing':
        return TourType.sightseeing;
      default:
        return null;
    }
  }

}


enum NotificationType {
  welcome,
  hotel,
  sightseeing,
  transport;

  /// Convert enum to API string value
  String? get value {
    switch (this) {
      case NotificationType.welcome:
        return 'welcome';
      case NotificationType.hotel:
        return 'hotel';
      case NotificationType.sightseeing:
        return 'sightseeing';
      case NotificationType.transport:
        return 'transport';
      default:
        return null;
    }
  }

  /// Create enum from string value
  static NotificationType? fromValue(String value) {
    switch (value.toLowerCase()) {
      case 'welcome':
        return NotificationType.welcome;
      case 'hotel':
        return NotificationType.hotel;
      case 'sightseeing':
        return NotificationType.sightseeing;
      case 'transport':
        return NotificationType.transport;
      default:
        return null;
    }
  }

}

enum ThingsToDoTypesEnum {
  Activities,
  Hotels,
  Vehicles,
  Yachts;

  /// Convert enum to API/string value
  String get value {
    switch (this) {
      case ThingsToDoTypesEnum.Activities:
        return 'Activities';
      case ThingsToDoTypesEnum.Hotels:
        return 'Hotels';
      case ThingsToDoTypesEnum.Vehicles:
        return 'Vehicles';
      case ThingsToDoTypesEnum.Yachts:
        return 'Yachts';
    }
  }

  /// Create enum from string value
  static ThingsToDoTypesEnum? fromValue(String value) {
    switch (value.toLowerCase()) {
      case 'activities':
        return ThingsToDoTypesEnum.Activities;
      case 'hotels':
        return ThingsToDoTypesEnum.Hotels;
      case 'vehicles':
        return ThingsToDoTypesEnum.Vehicles;
      case 'yachts':
        return ThingsToDoTypesEnum.Yachts;
      default:
        return null;
    }
  }
}