
class CustomerListItemModel {
  String? customerId;
  String? customerName;
  String? customerPhone;
  String? packageStatus;
  String? referenceNo;
  String? packageName;
  String? packageId;

  CustomerListItemModel({
    this.customerId,
    this.customerName,
    this.customerPhone,
    this.packageStatus,
    this.referenceNo,
    this.packageName,
    this.packageId,
  });

  factory CustomerListItemModel.fromJson(Map<String, dynamic> json) {
    return CustomerListItemModel(
      customerId: json['customer_id'] ?? '',
      customerName: json['customer_name'] ?? '',
      customerPhone: json['customer_phone'] ?? '',
      packageStatus: json['package_status'] ?? '',
      referenceNo: json['reference_no'] ?? '',
      packageName: json['package_name'] ?? '',
      packageId: json['package_id'] ?? '',
    );
  }
}

