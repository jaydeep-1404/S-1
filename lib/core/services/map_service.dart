import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class MapService {
  /// Open Google Maps with given latitude and longitude
  static const MethodChannel _channel = MethodChannel('com.example.mapservice/channel');

  /// Open Google Maps with given latitude and longitude
  static Future<void> openGoogleMaps({
    required BuildContext context,
    required double lat,
    required double long,
  }) async {
    try {
      await _channel.invokeMethod('openGoogleMaps', {
        'lat': lat,
        'long': long,
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open Google Maps: $e')),
      );
    }
  }

  /// Open Google Maps by address text
  static Future<void> openGoogleMapsByAddress({
    required BuildContext context,
    required String address,
  }) async {
    try {
      await _channel.invokeMethod('openGoogleMapsByAddress', {
        'address': address,
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open Google Maps: $e')),
      );
    }
  }





  /// Open Google/Apple Maps with latitude/longitude
  static Future<void> openMapWithLatLng(double lat, double lng) async {
    final Uri uri =
    Uri.parse("https://www.google.com/maps/search/?apis=1&query=$lat,$lng");
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch Maps");
    }
  }

  /// Open Google/Apple Maps with address string
  static Future<void> openMapWithAddress(String address) async {
    final encodedAddress = Uri.encodeComponent(address);
    final Uri uri = Uri.parse(
        "https://www.google.com/maps/search/?apis=1&query=$encodedAddress");
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch Maps");
    }
  }

  /// Smart function → tries lat/lng first, falls back to address if provided
  static Future<void> openSmartMap({
    double? lat,
    double? lng,
    String? address,
  }) async {
    if (lat != null && lng != null) {
      await openMapWithLatLng(lat, lng);
    } else if (address != null && address.isNotEmpty) {
      await openMapWithAddress(address);
    } else {
      throw Exception("No location data available");
    }
  }
}
