
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';

/// This class is used in the [HomeScreen] screen.

// ignore_for_file: must_be_immutable
class UserCurrentDetailsModel {
  UserCurrentDetailsModel({
    this.temperature,
    this.location,
  }) {
    location = location ?? "";
    temperature = temperature ?? "";
  }
  String? location;
  String? temperature;
}

class ServicesDataModel {
  String? id;
  DateTime? tourDate;
  String? time;
  String? pickUpLocation;
  String? tourName;
  String? package_id;
  String? phone;
  String? referenceNo;
  String? agentName;
  String? customerName;
  TourItem? tour;

  ServicesDataModel({
    this.id,
    this.tourDate,
    this.time,
    this.pickUpLocation,
    this.tourName,
    this.package_id,
    this.phone,
    this.referenceNo,
    this.agentName,
    this.customerName,
    this.tour,
  });

  factory ServicesDataModel.fromJson(Map<String, dynamic> json) => ServicesDataModel(
    id: json['id'] ?? "",
    tourDate: json['tour_date'] != null ? DateTime.tryParse(json['tour_date']) : null,
    time: json['time'] ?? "",
    pickUpLocation: json['pick_up_location'] ?? "",
    tourName: json['tour_name'] ?? "",
    package_id: json['package_id'] ?? "",
    phone: json['phone'] ?? "",
    referenceNo: json['reference_no'] ?? "",
    agentName: json['agent_name'] ?? "",
    customerName: json['customer_name'] ?? "",
    tour: json['tour'] != null ? TourItem.fromJson(json['tour']) : null,
  );
}
