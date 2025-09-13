
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/home_screen_first_cards.dart';

dynamic activitiesHomeSrc = [
  ActivityModel(
    id: '1',
    title: 'Visit Burj Khalifa',
    startDate: "2025-08-10T15:30:00",
    endDate: "2025-08-10T16:30:00",
    description: 'Visit',
    location: 'Downtown Dubai',
  ),
  ActivityModel(
    id: '2',
    title: 'Desert Safari Adventure',
    startDate: "2025-08-10T15:30:00",
    endDate: "2025-08-10T16:30:00",
    description: 'Visit',
    location: 'Al Lahbab Desert',
  ),
  ActivityModel(
    id: '3',
    title: 'Dubai Marina Yacht Ride',
    startDate: "2025-08-10T15:30:00",
    endDate: "2025-08-10T16:30:00",
    description: '18:30',
    location: 'Dubai Marina',
  ),
  ActivityModel(
    id: '4',
    title: 'Dinner at Atlantis The Palm',
    startDate: "2025-08-10T15:30:00",
    endDate: "2025-08-10T16:30:00",
    description: '20:00',
    location: 'The Palm Jumeirah',
  ),
];

dynamic card1 = [
  DidYouKnowModel(
    title: 'DID YOU KNOW?',
    description: "Dubai has the world's fastest roller coaster—it's faster than an F1 car! 🎢",
  ),
  DidYouKnowModel(
    title: 'DID YOU KNOW?',
    description: "Dubai has the world's fastest roller coaster—it's faster than an F1 car! 🎢",
  ),
  DidYouKnowModel(
    title: 'DID YOU KNOW?',
    description: "Dubai has the world's fastest roller coaster—it's faster than an F1 car! 🎢",
  ),
  DidYouKnowModel(
    title: 'DID YOU KNOW?',
    description: "Dubai has the world's fastest roller coaster—it's faster than an F1 car! 🎢",
  ),
  DidYouKnowModel(
    title: 'DID YOU KNOW?',
    description: "Dubai has the world's fastest roller coaster—it's faster than an F1 car! 🎢",
  ),
];

class ActivityModel {
  ActivityModel({
    this.id,
    this.title,
    this.startDate,
    this.endDate,
    this.description,
    this.location,
  }) {
    id = id ?? "";
    title = title ?? "";
    startDate = startDate ?? "";
    endDate = endDate ?? "";
    description = description ?? "";
    location = location ?? "";
  }

  String? id;
  String? title;
  String? startDate;
  String? endDate;
  String? description;
  String? location;
}
