import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';

import '../model/ticket_conversatio_model.dart';
import '../model/timeline_item_model.dart';

class TicketInfoCard extends StatelessWidget {
  final String title;
  final String ticketNumber;
  final String createdOn;
  final String channel;
  final int status;

  const TicketInfoCard({
    Key? key,
    required this.title,
    required this.ticketNumber,
    required this.createdOn,
    required this.channel,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: appTheme.colorFF2C3E50,
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 12.h),
          Text(ticketNumber,
              style:
              TextStyle(color: appTheme.colorFF747688, fontSize: 14.fSize)),
          SizedBox(height: 12.h),
          _buildInfoRow("created_on_lbl".tr(context), createdOn),
          SizedBox(height: 12.h),
          _buildInfoRow("channel_lbl".tr(context), channel),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("status_lbl".tr(context),
                  style: TextStyle(
                      color: appTheme.colorFF747688, fontSize: 14.fSize)),
              // Container(
              //   padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 4.h),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(20.h),
              //     color: statusColor.withOpacity(0.1),
              //   ),
              //   child: Text(
              //     status,
              //     style: TextStyle(
              //         color: statusColor,
              //         fontSize: 12.fSize,
              //         fontWeight: FontWeight.w500),
              //   ),
              // ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.h,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: getStatusBackgroundColor(status),
                  borderRadius: BorderRadius.circular(16.h),
                ),
                child: Text(
                  getTicketStatusText(status),
                  style: TextStyle(
                    color: getStatusColor(status),
                    fontSize: 12.fSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style:
            TextStyle(color: appTheme.colorFF747688, fontSize: 14.fSize)),
        Text(value,
            style:
            TextStyle(color: appTheme.colorFF2C3E50, fontSize: 14.fSize)),
      ],
    );
  }

  String getTicketStatusText(int? status) {
    switch (status) {
      case 2:
        return "In Progress";
      case 3:
        return "Pending";
      case 4:
        return "Resolved";
      case 5:
        return "Closed";
      default:
        return "";
    }
  }

  Color getStatusColor(int? status) {
    switch (status) {
      case 2: // Open
        return const Color(0xFFFB923C); // Orange
      case 3: // Pending
        return const Color(0xFF1D4ED8); // Blue
      case 4: // Resolved
        return Colors.white; // Text white
      case 5: // Closed
        return Colors.white; // Text white
      default:
        return appTheme.colorFF6B7280; // Neutral gray
    }
  }

  Color getStatusBackgroundColor(int? status) {
    switch (status) {
      case 2: // Open
        return const Color(0xFFFED7AA); // Light Orange
      case 3: // Pending
        return const Color(0xFFDBEAFE); // Light Blue
      case 4: // Resolved
        return const Color(0xFF15803D); // Green
      case 5: // Closed
        return const Color(0xFFDC2626); // Red
      default:
        return appTheme.colorFFE5E7EB; // Neutral gray
    }
  }

}

class YourQueryCard extends StatelessWidget {
  final String queryText;
  final String queryTime;

  const YourQueryCard({
    Key? key,
    required this.queryText,
    required this.queryTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("your_query_lbl".tr(context),
              style: TextStyle(
                  color: appTheme.colorFF2C3E50,
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 10.h),
          Container(
            width: double.maxFinite,
            padding: EdgeInsets.all(12.h),
            decoration: BoxDecoration(
              color: appTheme.colorFFEDE7F6,
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: Text(
              queryText,
              style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                color: appTheme.colorFF3B0E79,
                fontSize: 14.fSize,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            DateTimeHelper.timeAgo(queryTime),
            style: TextStyle(
                color: appTheme.colorFF6B7280, fontSize: 12.fSize),
          ),
        ],
      ),
    );
  }
}

class TimelineCard extends StatelessWidget {
  final List<TimelineItemModel> timelineItems;

  const TimelineCard({
    Key? key,
    required this.timelineItems,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("timeline_lbl".tr(context),
              style: TextStyle(
                  color: appTheme.colorFF2C3E50,
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 16.h),
          ListView.separated(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: timelineItems.length,
            separatorBuilder: (context, index) => SizedBox(height: 16.h),
            itemBuilder: (context, index) {
              final item = timelineItems[index];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 16.h,
                    width: 16.h,
                    margin: EdgeInsets.only(top: 2.h),
                    decoration: BoxDecoration(
                      color: (item.isCompleted ?? false)
                          ? appTheme.colorFF3B0E79
                          : appTheme.colorFFD1D5DB,
                      borderRadius: BorderRadius.circular(8.h),
                      border: Border.all(color: appTheme.white, width: 2.h),
                      boxShadow: [
                        BoxShadow(
                            color: appTheme.black.withAlpha(26),
                            blurRadius: 2.h),
                      ],
                    ),
                  ),
                  SizedBox(width: 16.h),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title ?? "",
                            style: TextStyle(
                                color: appTheme.colorFF2C3E50,
                                fontSize: 14.fSize,
                                fontWeight: FontWeight.w500)),
                        SizedBox(height: 2.h),
                        Text(item.time ?? "",
                            style: TextStyle(
                                color: appTheme.colorFF747688,
                                fontSize: 12.fSize)),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class SupportResponseCard extends StatelessWidget {
  final List<TicketConversationModel> conversation;

  const SupportResponseCard({
    Key? key,
    required this.conversation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "support_response_lbl".tr(context),
            style: TextStyle(
                color: appTheme.colorFF2C3E50,
                fontSize: 16.fSize,
                fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 16.h),

          ...conversation.map((convo) => Column(
            children: [
              Container(
                width: double.maxFinite,
                padding: EdgeInsets.all(12.h),
                margin: EdgeInsets.only(bottom: 5.h),
                decoration: BoxDecoration(
                  color: convo.incoming ? appTheme.colorFFEDE7F6 : appTheme.colorFFF0FDF4,
                  borderRadius: BorderRadius.circular(8.h),
                ),
                child: Text(
                convo.bodyText.trim(),
                  style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                    color: appTheme.blackCustom,
                    fontSize: 13.fSize,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    getSupportName(convo.fromEmail),
                    style: TextStyle(
                      color: appTheme.colorFF747688, fontSize: 12.fSize,
                    ),
                  ),
                  Text(
                    DateTimeHelper.timeAgo(convo.createdAt),
                    style: TextStyle(
                      color: appTheme.colorFF747688, fontSize: 12.fSize,),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
            ],
          ),),
        ],
      ),
    );
  }

  String getSupportName(String fromEmail) {
    // fromEmail example: "Analog <support@jdmakwana1404.freshdesk.com>"
    final regex = RegExp(r'^(.+?)\s<.*>$');
    final match = regex.firstMatch(fromEmail);
    if (match != null) {
      return match.group(1) ?? '';
    }
    return '';
  }
  
}

class FollowUpSection extends StatelessWidget {
  final TextEditingController messageController;
  final VoidCallback onSendMessage;
  final ValueChanged<String> onMessageChanged;
  final bool isLoading;

  const FollowUpSection({
    Key? key,
    required this.messageController,
    required this.onSendMessage,
    required this.onMessageChanged,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      color: appTheme.white,
      padding: EdgeInsets.all(16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("followup_message_lbl".tr(context),
              style: TextStyle(
                  color: appTheme.colorFF2C3E50,
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 16.h),
          Container(
            width: double.maxFinite,
            height: 80.h,
            padding: EdgeInsets.all(12.h),
            decoration: BoxDecoration(
                color: appTheme.white,
                border: Border.all(color: appTheme.colorFF90A4AE),
                borderRadius: BorderRadius.circular(8.h)),
            child: TextField(
              controller: messageController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: InputDecoration(
                  hintText: "message_hint_lbl".tr(context),
                  hintStyle: TextStyle(
                      color: appTheme.colorFF747688, fontSize: 14.fSize),
                  border: InputBorder.none),
              style:
              TextStyle(color: appTheme.colorFF2C3E50, fontSize: 14.fSize),
              onChanged: onMessageChanged,
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            width: double.maxFinite,
            child: ElevatedButton(
              onPressed: isLoading ? null : onSendMessage,
              style: ElevatedButton.styleFrom(
                  backgroundColor: appTheme.colorFF3B0E79,
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.h))),
              child: isLoading
                  ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(appTheme.white),
                ),
              )
                  : Text("send_message_lbl".tr(context),
                  style: TextStyle(
                      color: appTheme.white,
                      fontSize: 16.fSize,
                      fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }
}
