/// This class is used in the [TicketDetailScreen] screen.

// ignore_for_file: must_be_immutable
class TicketDetailModel {
  TicketDetailModel({
    this.title,
    this.ticketNumber,
    this.createdDate,
    this.channel,
    this.status,
    this.userQuery,
    this.queryTime,
    this.supportExecutive,
    this.responseTime,
  }) {
    title = title ?? 'Airport Transfer Issue';
    ticketNumber = ticketNumber ?? '#TK-2024-001';
    createdDate = createdDate ?? 'July 20, 2024';
    channel = channel ?? 'In-app Support';
    status = status ?? 'In Progress';
    userQuery = userQuery ??
        'Our driver was 40 minutes late and didn\'t have a nameplate. Please check.';
    queryTime = queryTime ?? '2 hours ago';
    supportExecutive = supportExecutive ?? 'Priya – Support Executive';
    responseTime = responseTime ?? '1 hour ago';
  }

  String? title;
  String? ticketNumber;
  String? createdDate;
  String? channel;
  String? status;
  String? userQuery;
  String? queryTime;
  String? supportExecutive;
  String? responseTime;
}
