class Todo {
  String? id;
  String? todoType;
  FileData? image;
  List<Segment>? segments;
  DateTime? createdAt;
  DateTime? lastModifiedAt;

  Todo({
    this.id,
    this.todoType,
    this.image,
    this.segments,
    this.createdAt,
    this.lastModifiedAt,
  });

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
    id: json['id'] ?? "",
    todoType: json['todo_type'] ?? "",
    image: json['image'] != null
        ? FileData.fromJson(json['image'])
        : null,
    segments: json['segments'] != null
        ? List<Segment>.from(
        json['segments'].map((x) => Segment.fromJson(x)))
        : null,
    createdAt: json['created_at'] != null
        ? DateTime.tryParse(json['created_at'])
        : null,
    lastModifiedAt: json['last_modified_at'] != null
        ? DateTime.tryParse(json['last_modified_at'])
        : null,
  );
}

class Segment {
  String? id;
  String? segmentName;
  String? segmentDesc;
  List<Place>? places;

  Segment({this.id, this.segmentName, this.segmentDesc, this.places});

  factory Segment.fromJson(Map<String, dynamic> json) => Segment(
    id: json['id'] ?? "",
    segmentName: json['segment_name'] ?? "",
    segmentDesc: json['segment_desc'] ?? "",
    places: json['places'] != null
        ? List<Place>.from(json['places'].map((x) => Place.fromJson(x)))
        : null,
  );
}

class Place {
  String? id;
  String? placeName;
  String? placeDesc;
  FileData? document;
  FileData? image;

  Place({this.id, this.placeName, this.placeDesc, this.document, this.image});

  factory Place.fromJson(Map<String, dynamic> json) => Place(
    id: json['id'] ?? "",
    placeName: json['place_name'] ?? "",
    placeDesc: json['place_desc'] ?? "",
    document: json['document'] != null
        ? FileData.fromJson(json['document'])
        : null,
    image: json['image'] != null ? FileData.fromJson(json['image']) : null,
  );
}

/// Nested file object
class FileData {
  String? id;
  String? fileUrl;
  String? name;

  FileData({this.id, this.fileUrl, this.name});

  factory FileData.fromJson(Map<String, dynamic> json) => FileData(
    id: json['id'] ?? "",
    fileUrl: json['file_url'] ?? "",
    name: json['name'] ?? "",
  );
}
