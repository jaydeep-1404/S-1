import 'package:sufalamtech_s_application_2/core/app_export.dart';

dynamic msgs = [
  NotificationItemModel(
    icon: ImageConstant.imgBuilding05Purple90001,
    title: 'Check-Out Reminder',
    description: 'Your stay at Aspire Zone ends today at 11:00 AM. Please check out on time.',
    time: '2025-07-30 09:45:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBinoculars1,
    title: 'Museum Visit Starts Soon',
    description: 'Your guided tour at the Museum of Islamic Art starts at 2:00 PM.',
    time: '2025-07-30 13:15:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPromocode2,
    title: 'New Discount Code Available!',
    description: 'Use code DOHA25 for 25% off on selected attractions.',
    time: '2025-07-30 12:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgCar01Purple90001,
    title: 'Private Driver Assigned',
    description: 'Your driver for today’s city tour has been confirmed.',
    time: '2025-07-30 08:15:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPlanePurple90001,
    title: 'Flight Details Updated',
    description: 'Your departure from Doha is now scheduled for 10:30 PM.',
    time: '2025-07-29 22:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBuilding05Purple90001,
    title: 'Late Checkout Approved',
    description: 'Your late checkout request until 2:00 PM is confirmed.',
    time: '2025-07-31 07:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBinoculars1,
    title: 'Evening Cruise Invitation',
    description: 'Join the Dhow cruise dinner at 7:30 PM near Corniche Pier.',
    time: '2025-07-31 16:30:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPromocode2,
    title: 'Free Entry Pass Received',
    description: 'You’ve received a free pass to Katara Cultural Village.',
    time: '2025-07-31 10:30:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgCar01Purple90001,
    title: 'Pickup Point Changed',
    description: 'Your pickup for the dune safari has been moved to Gate B.',
    time: '2025-07-30 05:30:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPlanePurple90001,
    title: 'Travel Insurance Reminder',
    description: 'Don’t forget to download your travel insurance documents.',
    time: '2025-07-28 14:00:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBuilding05Purple90001,
    title: 'Accommodation Change Alert',
    description: 'You’ve been upgraded to a suite at Al Messila Resort.',
    time: '2025-08-01 09:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBinoculars1,
    title: 'Camel Ride Confirmed',
    description: 'Your desert camel ride is confirmed for 5:00 PM today.',
    time: '2025-07-30 15:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPromocode2,
    title: 'Reward Earned!',
    description: 'You earned 150 trip points for today’s activities.',
    time: '2025-07-30 20:00:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgCar01Purple90001,
    title: 'Limo Ride Ready',
    description: 'Your limousine will arrive at 6:00 PM for dinner pickup.',
    time: '2025-07-30 17:30:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPlanePurple90001,
    title: 'Travel Survey',
    description: 'Let us know how your experience in Doha has been so far.',
    time: '2025-07-29 18:00:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBuilding05Purple90001,
    title: 'Room Cleaning Scheduled',
    description: 'Your room cleaning is scheduled for 1:00 PM today.',
    time: '2025-07-30 11:45:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgBinoculars1,
    title: 'Souq Waqif Tour',
    description: 'Local market tour starts at 3:30 PM with guide Fatima.',
    time: '2025-07-30 13:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPromocode2,
    title: 'Loyalty Bonus Added',
    description: 'You’ve received a bonus 200 points in your account.',
    time: '2025-07-30 22:00:00',
    hasUnreadIndicator: true,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgCar01Purple90001,
    title: 'EV Shuttle Available',
    description: 'An electric shuttle is available for mall transport.',
    time: '2025-07-30 16:20:00',
    hasUnreadIndicator: false,
  ),
  NotificationItemModel(
    icon: ImageConstant.imgPlanePurple90001,
    title: 'Weather Update',
    description: 'Tomorrow’s forecast: 39°C and sunny. Stay hydrated!',
    time: '2025-07-30 06:00:00',
    hasUnreadIndicator: false,
  ),
];


class NotificationItemModel {
  NotificationItemModel({
    this.icon,
    this.title,
    this.description,
    this.time,
    this.hasUnreadIndicator,
  }) {
    icon = icon ?? '';
    title = title ?? '';
    description = description ?? '';
    time = time ?? '';
    hasUnreadIndicator = hasUnreadIndicator ?? false;
  }

  String? icon;
  String? title;
  String? description;
  String? time;
  bool? hasUnreadIndicator;
}
