
class DeviceIdResponse {
  final String? deviceId;
  final String? os;
  final String? browser;

  DeviceIdResponse({
    this.deviceId,
    this.os,
    this.browser,
  });

  factory DeviceIdResponse.fromJson(Map<String, dynamic> json) {
    return DeviceIdResponse(
      deviceId: json['device_id'] ?? '',
      os: json['os'] ?? '',
      browser: json['browser'] ?? '',
    );
  }
}
