class PackageData {
  final String id;
  final String name;
  final Media? image;
  final DateTime? startDate;
  final DateTime? endDate;
  final Person? customer;
  final String customerPhone;
  final Person? staff;
  final Person? agent;
  final String? referenceNo;
  final String? agentNumber;
  final String? packageStatus;
  final bool isVipCustomer;
  final List<TourItem> tour;

  PackageData({
    this.id = "",
    this.name = "",
    this.image,
    this.startDate,
    this.endDate,
    this.customer,
    this.customerPhone = "",
    this.staff,
    this.agent,
    this.referenceNo = "",
    this.agentNumber = "",
    this.packageStatus = "",
    this.isVipCustomer = false,
    List<TourItem>? tour,
  }) : tour = tour ?? [];

  factory PackageData.fromJson(Map<String, dynamic>? json) {
    if (json == null) return PackageData();
    return PackageData(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      image: json['image'] != null ? Media.fromJson(json['image']) : null,
      startDate: json['startdate'] != null ? DateTime.tryParse(json['startdate']) : null,
      endDate: json['enddate'] != null ? DateTime.tryParse(json['enddate']) : null,
      customer: json['customer'] != null ? Person.fromJson(json['customer']) : null,
      customerPhone: json['customer_phone'] ?? "",
      staff: json['staff'] != null ? Person.fromJson(json['staff']) : null,
      agent: json['agent'] != null ? Person.fromJson(json['agent']) : null,
      referenceNo: json['reference_no'] ?? "",
      agentNumber: json['agent_number'] ?? "",
      packageStatus: json['package_status'] ?? "",
      isVipCustomer: json['is_vip_customer'] ?? false,
      tour: json['tour'] != null
          ? (json['tour'] as List).map((x) => TourItem.fromJson(x)).toList()
          : [],
    );
  }
}

class Person {
  final String id;
  final String name;

  Person({this.id = "", this.name = ""});

  factory Person.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Person();
    return Person(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class TourItem {
  final String id;
  final String event;
  final String tourImageUrl;
  final DateTime? tourDate;
  final TourDetail? tour;
  final Location? pickUpFrom;
  final Location? pickUpLocation;
  final Location? dropOffTo;
  final Location? dropOffLocation;
  final String pickUpTime;
  final String driverName;
  final String driverPhone;
  final List<Supplier> suppliers;
  final String customerPhone;
  final TourDetail? tourType;
  final CustomerDetail? customerDetail;
  final int adultCount;
  final Map<String, String> childCount;
  final Map<String, String> infantCount;
  final String description;
  final String remark;
  final String status;
  final List<Media> media;
  final List<Comment> comments;

  TourItem({
    this.id = "",
    this.event = "",
    this.tourImageUrl = "",
    this.tourDate,
    this.tour,
    this.pickUpFrom,
    this.pickUpLocation,
    this.dropOffTo,
    this.dropOffLocation,
    this.pickUpTime = "",
    this.driverName = "",
    this.driverPhone = "",
    List<Supplier>? suppliers,
    this.customerPhone = "",
    this.tourType,
    this.customerDetail,
    this.adultCount = 0,
    Map<String, String>? childCount,
    Map<String, String>? infantCount,
    this.description = "",
    this.remark = "",
    this.status = "",
    List<Media>? media,
    List<Comment>? comments,
  })  : suppliers = suppliers ?? [],
        childCount = childCount ?? {},
        infantCount = infantCount ?? {},
        media = media ?? [],
        comments = comments ?? [];

  factory TourItem.fromJson(Map<String, dynamic>? json) {
    if (json == null) return TourItem();
    return TourItem(
      id: json['id'] ?? "",
      event: json['event'] ?? "",
      tourImageUrl: json['tour_image_url'] ?? "",
      tourDate: json['tour_date'] != null ? DateTime.tryParse(json['tour_date']) : null,
      tour: json['tour'] != null ? TourDetail.fromJson(json['tour']) : null,
      pickUpFrom: json['pick_up_from'] != null ? Location.fromJson(json['pick_up_from']) : null,
      pickUpLocation: json['pick_up_location'] != null ? Location.fromJson(json['pick_up_location']) : null,
      dropOffTo: json['drop_off_to'] != null ? Location.fromJson(json['drop_off_to']) : null,
      dropOffLocation: json['drop_off_location'] != null ? Location.fromJson(json['drop_off_location']) : null,
      pickUpTime: json['pick_up_time'] ?? "",
      driverName: json['driver_name'] ?? "",
      driverPhone: json['driver_phone'] ?? "",
      suppliers: json['suppliers'] != null
          ? (json['suppliers'] as List).map((x) => Supplier.fromJson(x)).toList()
          : [],
      customerPhone: json['customer_phone'] ?? "",
      tourType: json['tour_type'] != null ? TourDetail.fromJson(json['tour_type']) : null,
      customerDetail: json['customer'] != null ? CustomerDetail.fromJson(json['customer']) : null,
      adultCount: json['adult_count'] ?? 0,
      childCount: json['child_count'] != null ? Map<String, String>.from(json['child_count']) : {},
      infantCount: json['infant_count'] != null ? Map<String, String>.from(json['infant_count']) : {},
      description: json['description'] ?? "",
      remark: json['remark'] ?? "",
      status: json['status'] ?? "",
      media: json['media'] != null ? (json['media'] as List).map((x) => Media.fromJson(x)).toList() : [],
      comments: json['comments'] != null ? (json['comments'] as List).map((x) => Comment.fromJson(x)).toList() : [],
    );
  }
}

class TourDetail {
  final String id;
  final String name;

  TourDetail({this.id = "", this.name = ""});

  factory TourDetail.fromJson(Map<String, dynamic>? json) {
    if (json == null) return TourDetail();
    return TourDetail(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class CustomerDetail {
  final String id;
  final String name;

  CustomerDetail({this.id = "", this.name = ""});

  factory CustomerDetail.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CustomerDetail();
    return CustomerDetail(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class Location {
  final String id;
  final String name;

  Location({this.id = "", this.name = ""});

  factory Location.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Location();
    return Location(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}

class Supplier {
  final String id;
  final String name;
  final String code;
  final String phone;
  final String confirmationNumber;

  Supplier({
    this.id = "",
    this.name = "",
    this.code = "",
    this.phone = "",
    this.confirmationNumber = "",
  });

  factory Supplier.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Supplier();
    return Supplier(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      code: json['code'] ?? "",
      phone: json['phone'] ?? "",
      confirmationNumber: json['confirmation_number'] ?? "",
    );
  }
}

class Media {
  final String id;
  final String name;
  final String fileUrl;

  Media({this.id = "", this.name = "", this.fileUrl = ""});

  factory Media.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Media();
    return Media(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
      fileUrl: json['file_url'] ?? "",
    );
  }
}

class Comment {
  final User? user;
  final String id;
  final String comment;

  Comment({this.user, this.id = "", this.comment = ""});

  factory Comment.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Comment();
    return Comment(
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      id: json['id'] ?? "",
      comment: json['comment'] ?? "",
    );
  }
}

class User {
  final String id;
  final String name;

  User({this.id = "", this.name = ""});

  factory User.fromJson(Map<String, dynamic>? json) {
    if (json == null) return User();
    return User(
      id: json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}
