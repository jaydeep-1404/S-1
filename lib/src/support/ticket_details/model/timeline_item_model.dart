/// This class is used in the [TicketDetailScreen] screen for timeline items.

// ignore_for_file: must_be_immutable
class TimelineItemModel {
  TimelineItemModel({
    this.title,
    this.time,
    this.isCompleted,
  }) {
    title = title ?? '';
    time = time ?? '';
    isCompleted = isCompleted ?? false;
  }

  String? title;
  String? time;
  bool? isCompleted;
}
