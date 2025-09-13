
class AgentPackagesStatsModel {
  final int customerCount;
  final int activePackages;
  final int completedPackages;
  final int upcomingPackages;

  AgentPackagesStatsModel({
    required this.customerCount,
    required this.activePackages,
    required this.completedPackages,
    required this.upcomingPackages,
  });

  /// From JSON
  factory AgentPackagesStatsModel.fromJson(Map<String, dynamic> json) {
    return AgentPackagesStatsModel(
      customerCount: json['customer_count'] ?? 0,
      activePackages: json['active_packages'] ?? 0,
      completedPackages: json['completed_packages'] ?? 0,
      upcomingPackages: json['upcoming_packages'] ?? 0,
    );
  }
}
