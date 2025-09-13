import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import '../../../../core/enums/common_enums.dart';

class CustomerCard extends StatelessWidget {
  final String? referenceNo;
  final String? name;
  final String? phone;
  final String? tripName;
  final String? status;
  final VoidCallback? onTap;

  const CustomerCard({
    super.key,
    this.referenceNo,
    this.name,
    this.phone,
    this.tripName,
    this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            // Header with Reference No
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: appTheme.colorFFEDE7F6,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Text(
                (referenceNo.toString().isNotEmpty ? "#${referenceNo}": ""),
                style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                  color: appTheme.colorFF4A148C,
                ),
              ),
            ),
            // Customer Name & Phone Row
            Padding(
              padding: EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name ?? "",
                          style: TextStyleHelper.instance.body14SemiBold.copyWith(
                            color: appTheme.blackCustom,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            // Add Icon/Image here if needed
                            // CustomImageView(
                            //   imagePath: ImageConstant.img_emoji_bad,
                            //   height: 20,
                            //   width: 20,
                            // ),
                            SizedBox(height: 10),
                            Text(
                              phone ?? "",
                              style: TextStyleHelper.instance.body14SemiBold.copyWith(
                                color: appTheme.grey500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: PackageStatus.colorFromString(status ?? "").withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status ?? "",
                      style: TextStyle(
                        color: PackageStatus.colorFromString(status ?? ""),
                        fontWeight: FontWeight.w600,
                        fontSize: 12
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Dotted Line Divider
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: DottedLine(
                dashColor: appTheme.grey300,
              ),
            ),
            // Footer Row (Trip Details)
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      tripName ?? "",
                      style: TextStyle(
                        color: appTheme.colorFF4A148C,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16, color: appTheme.colorFF4A148C),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
