class TravelDocumentsModel {
  List<String>? tabs;

  TravelDocumentsModel({
    this.tabs,
  }) {
    tabs = tabs;
  }
}

class DocViewArguments {
  final String title;
  final String documentUrl;
  final String fileName;
  final String documentId;
  final String? phoneNo;
  final String? name;

  DocViewArguments({
    required this.title,
    required this.documentUrl,
    required this.fileName,
    required this.documentId,
    this.phoneNo,
    this.name,
  });
}