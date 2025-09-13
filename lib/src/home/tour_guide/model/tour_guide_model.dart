
class TourGuideItemsModel {
  final String iconPath;
  final String title;
  final String description;

  TourGuideItemsModel({
    required this.iconPath,
    required this.title,
    required this.description,
  });
}


class TourGuideItemModel {
  final String? id;
  final String? title;
  final String? subtitle;
  final String? description;
  final List<Activity> activities;

  TourGuideItemModel({
    this.id,
    this.title,
    this.subtitle,
    this.description,
    this.activities = const [],
  });

  factory TourGuideItemModel.fromJson(Map<String, dynamic> json) {
    return TourGuideItemModel(
      id: json['id'] as String?,
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      description: json['description'] as String?,
      activities: (json['activities'] as List<dynamic>?)
          ?.map((e) => Activity.fromJson(e))
          .toList() ??
          [],
    );
  }
}

class Activity {
  final String? id;
  final String? name;
  final String? description;

  Activity({
    this.id,
    this.name,
    this.description,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
    );
  }
}