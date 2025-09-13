import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/src/notifications/models/notifications_model.dart';
import '../../../core/enums/common_enums.dart';
import '../../../widgets/custom_image_view.dart';
import '../../../core/app_export.dart';
import 'package:intl/intl.dart';
import '../../../../core/services/app_session_service.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationModel? item;
  final AppSessionService session;
  final void Function()? onTap;
  const NotificationItemWidget({
    Key? key,
    this.item,
    required this.session,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? (){},
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.white,
          border: Border.all(color: appTheme.colorFFF9FAFB),
          borderRadius: BorderRadius.circular(12.h),
        ),
        padding: EdgeInsets.all(16.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: appTheme.colorFFEDE7F6,
                borderRadius: BorderRadius.circular(14.h),
              ),
              padding: EdgeInsets.all(8.h),
              child: CustomImageView(
                imagePath: getNotificationImage(item?.event ?? ""),
                height: 16.h,
                width: 16.h,
              ),
            ),
            SizedBox(width: 16.h),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(),
                  SizedBox(height: 4.h),
                  _buildDescription(),
                  SizedBox(height: 4.h),
                  _buildDetailsRow(),
                ],
              ),
            ),
            SizedBox(width: 16.h),
            _buildTimeAndStatus(),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      item?.title ?? '',
      style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
        color: appTheme.colorFF2C3E50,
        height: 1.25,
      ),
    );
  }

  Widget _buildDescription() {
    if (session.userType.isCustomer) {
      return Text(
        item?.description ?? '',
        style: TextStyleHelper.instance.body14RegularRoboto.copyWith(
          color: appTheme.colorFF747688,
          height: 1.35,
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildDetailsRow() {
    if (!session.userType.isAgent) return const SizedBox.shrink();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pick-up",
                style: TextStyleHelper.instance.body12Regular.copyWith(
                  color: appTheme.colorFF747688,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                item?.pickUp ?? '-',
                style: TextStyleHelper.instance.body14SemiBold.copyWith(
                  color: appTheme.colorFF2C3E50,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 16), // spacing between columns
        // Second Column (Drop-off)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Drop-off",
                style: TextStyleHelper.instance.body12Regular.copyWith(
                  color: appTheme.colorFF747688,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                item?.dropOf ?? '-',
                style: TextStyleHelper.instance.body14SemiBold.copyWith(
                  color: appTheme.colorFF2C3E50,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeAndStatus() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          _formatTime(item?.createdAt.toString()),
          style: TextStyleHelper.instance.body12RegularRoboto.copyWith(
            color: appTheme.colorFF90A4AE,
          ),
        ),
        if (item?.isRead != true) ...[
          SizedBox(height: 8.h),
          Container(
            height: 8.h,
            width: 8.h,
            decoration: BoxDecoration(
              color: appTheme.colorFFFF3C01,
              borderRadius: BorderRadius.circular(4.h),
            ),
          ),
        ],
      ],
    );
  }

  String _formatTime(String? dateTimeStr) {
    if (dateTimeStr == null || dateTimeStr.isEmpty) return '';

    try {
      DateTime dateTime = DateTime.parse(dateTimeStr);
      return DateFormat('hh:mm a').format(dateTime);
    } catch (e) {
      return dateTimeStr;
    }
  }

  String getNotificationImage(String event) {
    final type = NotificationType.fromValue(event);

    switch (type) {
      case NotificationType.welcome:
        return ImageConstant.img_welcome_hand_icon;
      case NotificationType.hotel:
        return ImageConstant.img_tour_event_hotel_checkout_customer;
      case NotificationType.transport:
        return ImageConstant.img_person_with_car_icon;
      case NotificationType.sightseeing:
        return ImageConstant.img_couples_icon;
      default:
        return "";
    }
  }

}
