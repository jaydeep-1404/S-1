import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/models/support_tickets_model.dart';

import '../../../../core/app_export.dart';
import '../../../../core/services/date_time_helper.dart';
import '../../../../widgets/custom_image_view.dart';

class TicketItemWidget extends StatelessWidget {
  final SupportTicketsModel ticket;
  final VoidCallback? onTap;

  const TicketItemWidget({
    Key? key,
    required this.ticket,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          color: appTheme.white,
          borderRadius: BorderRadius.circular(12.h),
          boxShadow: [
            BoxShadow(
              color: appTheme.black.withAlpha(13),
              blurRadius: 8.h,
              offset: Offset(0, 2.h),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticket.subject ?? '',
                        style: TextStyle(
                          color: appTheme.colorFF1F2937,
                          fontSize: 14.fSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        ticket.id != null ? "#TK-${ticket.id}" : '',
                        style: TextStyle(
                          color: appTheme.colorFF1F2937,
                          fontSize: 12.fSize,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                CustomImageView(
                  imagePath: ImageConstant.imgFrameBluegray30001,
                  height: 14.h,
                  width: 8.h,
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateTimeHelper.isoToDayMonthYear(ticket.createdAt).isNotEmpty
                      ? "Created ${DateTimeHelper.isoToDayMonthYear(ticket.createdAt)}"
                      : "",
                  style: TextStyle(
                    color: appTheme.colorFF6B7280,
                    fontSize: 12.fSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.h,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: getStatusBackgroundColor(ticket.status),
                    borderRadius: BorderRadius.circular(16.h),
                  ),
                  child: Text(
                    getTicketStatusText(ticket.status),
                    style: TextStyle(
                      color: getStatusColor(ticket.status),
                      fontSize: 12.fSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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
