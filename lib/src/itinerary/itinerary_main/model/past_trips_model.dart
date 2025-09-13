
class PackagesListModel {
  final String id;
  final String name;
  final PackageImage? image;
  final String customerId;
  final String agentId;
  final String staffId;
  final String customerName;
  final String customerPhone;
  final String agentName;
  final String referenceNo;
  final String agentNumber;
  final String staffName;
  final DateTime? startDate;
  final DateTime? endDate;
  final String packageStatus;

  PackagesListModel({
    this.id = '',
    this.name = '',
    this.image,
    this.customerId = '',
    this.agentId = '',
    this.staffId = '',
    this.customerName = '',
    this.customerPhone = '',
    this.agentName = '',
    this.referenceNo = '',
    this.agentNumber = '',
    this.staffName = '',
    this.startDate,
    this.endDate,
    this.packageStatus = '',
  });

  factory PackagesListModel.fromJson(Map<String, dynamic> json) {
    return PackagesListModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image'] != null ? PackageImage.fromJson(json['image']) : null,
      customerId: json['customer_id']?.toString() ?? '',
      agentId: json['agent_id']?.toString() ?? '',
      staffId: json['staff_id']?.toString() ?? '',
      customerName: json['customer_name']?.toString() ?? '',
      customerPhone: json['customer_phone']?.toString() ?? '',
      agentName: json['agent_name']?.toString() ?? '',
      referenceNo: json['reference_no']?.toString() ?? '',
      agentNumber: json['agent_number']?.toString() ?? '',
      staffName: json['staff_name']?.toString() ?? '',
      startDate: _parseDate(json['start_date']),
      endDate: _parseDate(json['end_date']),
      packageStatus: json['package_status']?.toString() ?? '',
    );
  }

  static DateTime? _parseDate(dynamic dateValue) {
    if (dateValue == null || dateValue.toString().isEmpty) return null;
    try {
      return DateTime.parse(dateValue.toString());
    } catch (_) {
      return null;
    }
  }
}

class PackageImage {
  final String id;
  final String fileUrl;

  PackageImage({
    this.id = '',
    this.fileUrl = '',
  });

  factory PackageImage.fromJson(Map<String, dynamic> json) {
    return PackageImage(
      id: json['id']?.toString() ?? '',
      fileUrl: json['file_url']?.toString() ?? '',
    );
  }

}
