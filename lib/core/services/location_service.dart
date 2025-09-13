import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

/// ----------------------
/// Location Service
/// ----------------------
class LocationService {
  /// Get current location details as a model
  static Future<LocationModel> getLocationData() async {
    // Permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Location permission denied");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission permanently denied");
    }

    // Get position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Reverse geocode to get address
    List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
    Placemark place = placemarks.first;

    return LocationModel.fromPlacemark(
      position.latitude,
      position.longitude,
      place,
    );
  }

}


class LocationModel {
  final double latitude;
  final double longitude;
  final String address;
  final String city;
  final String state;
  final String country;
  final String postalCode;

  LocationModel({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
  });

  factory LocationModel.fromPlacemark(
      double latitude, double longitude, Placemark place) {
    return LocationModel(
      latitude: latitude,
      longitude: longitude,
      address:
      "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}, ${place.postalCode}",
      city: place.locality ?? "",
      state: place.administrativeArea ?? "",
      country: place.country ?? "",
      postalCode: place.postalCode ?? "",
    );
  }

  @override
  String toString() {
    return "$city, $country";
  }
}
