
class LiveChatSupportModel {
  LiveChatSupportModel({
    this.supportAgentName,
    this.supportAgentImage,
    this.supportAgentTitle,
  }) {
    supportAgentName = supportAgentName ?? "Hasan Ali";
    supportAgentImage = supportAgentImage ?? "assets/images/img_frame_4107.png";
    supportAgentTitle = supportAgentTitle ?? "From Trip Mate";
  }

  String? supportAgentName;
  String? supportAgentImage;
  String? supportAgentTitle;
}
