
import 'dart:ui';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';

dynamic itineraryData = MyTripsModel(
  currentTrip: TripItemModel(
    title: 'Trip from Ahmedabad to Doha and Dubai',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ends in 6 days',
    imagePath: ImageConstant.imgRectangle4170,
  ),
);

// Sample Events
final List<TimelineEvent> mainTimelines = [
  TimelineEvent(
    dateHeader: 'JULY 12, 2025 - SATURDAY',
    time: '02:00',
    title: 'Airport Cab',
    description: 'Pickup from Salwa Road, Gate 4, Arrival Terminal.',
    iconPath: ImageConstant.imgCar01,
    iconBackgroundColor: appTheme.colorFF2C3E50,
  ),
  TimelineEvent(
    time: '03:44',
    title: 'AMD → DOH',
    description: 'Flight QR 535 (Qatar Airways), Seat 21B.',
    iconPath: ImageConstant.imgPlane,
    iconBackgroundColor: appTheme.colorFFFFD101,
  ),
  TimelineEvent(
    dateHeader: 'JULY 13, 2025 - SUNDAY',
    time: '20:44',
    title: 'DOH → DXB',
    description: 'Flight FZ 6 (Flydubai), Terminal 2 Departure.',
    iconPath: ImageConstant.imgBuilding05,
    iconBackgroundColor: appTheme.colorFF3B0E79,
  ),
  TimelineEvent(
    time: '22:00',
    title: 'Hotel Check-in',
    description: 'Rove City Centre, Deira, Dubai.',
    iconPath: ImageConstant.imgCar01,
    iconBackgroundColor: appTheme.colorFF2C3E50,
  ),
  TimelineEvent(
    time: '03:44',
    title: 'AMD → DOH',
    description: 'Flight QR 535 (Qatar Airways), Seat 21B.',
    iconPath: ImageConstant.imgBuilding05,
    iconBackgroundColor: appTheme.colorFF3B0E79,
  ),
  TimelineEvent(
    dateHeader: 'JULY 13, 2025 - SUNDAY',
    time: '20:44',
    title: 'DOH → DXB',
    description: 'Flight FZ 6 (Flydubai), Terminal 2 Departure.',
    iconPath: ImageConstant.imgPlane,
    iconBackgroundColor: appTheme.colorFFFFD101,
  ),
  TimelineEvent(
    time: '22:00',
    title: 'Hotel Check-in',
    description: 'Rove City Centre, Deira, Dubai.',
    iconPath: ImageConstant.imgBuilding05,
    iconBackgroundColor: appTheme.colorFF3B0E79,
  ),
];

final List<TimelineEvent> viewTimelines = [
  TimelineEvent(
    dateHeader: 'JULY 12, 2025 - SATURDAY',
    time: '02:00',
    title: 'Airport Cab',
    description: 'Pickup from Salwa Road, Gate 4, Arrival Terminal.',
    iconPath: ImageConstant.imgCar01,
    iconBackgroundColor: appTheme.colorFF2C3E50,
  ),
  TimelineEvent(
    time: '03:44',
    title: 'AMD → DOH',
    description: 'Flight QR 535 (Qatar Airways), Seat 21B.',
    iconPath: ImageConstant.imgPlane,
    iconBackgroundColor: appTheme.colorFFFFD101,
  ),
];

dynamic pastTrips = [
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),
  TripItemModel(
    title: 'Trip from Ahmedabad to Nairobi',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle4170100x96,
  ),
  TripItemModel(
    title: 'Raleigh, NC, April 2025',
    dateRange: 'Apr 10, Thu - Apr 15, Tue (6 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41701,
  ),
  TripItemModel(
    title: 'Ahmedabad to Italy',
    dateRange: 'Jul 12, Sat - Jul 19, Sat (8 days)',
    endTime: 'Ended',
    imagePath: ImageConstant.imgRectangle41702,
  ),

];

class MyTripsModel {
  MyTripsModel({
    this.currentTrip,
  });
  TripItemModel? currentTrip;
}

class TimelineEvent {
  final String? dateHeader;
  final String? time;
  final String? label;
  final String? title;
  final String? description;
  final String? iconPath;
  final Color? iconBackgroundColor;

  TimelineEvent({
    this.dateHeader,
    this.time,
    this.label,
    this.title,
    this.description,
    this.iconPath,
    this.iconBackgroundColor,
  });
}

class TripItemModel {
  TripItemModel({
    this.title,
    this.dateRange,
    this.endTime,
    this.imagePath,
  }) {
    title = title ?? '';
    dateRange = dateRange ?? '';
    endTime = endTime ?? '';
    imagePath = imagePath ?? '';
  }

  String? title;
  String? dateRange;
  String? endTime;
  String? imagePath;
}

