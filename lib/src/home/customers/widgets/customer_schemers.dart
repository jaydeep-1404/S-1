import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';
import 'package:sufalamtech_s_application_2/theme/theme_helper.dart';

class CustomerCardSkeletonList extends StatelessWidget {
  const CustomerCardSkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: 4,
      itemBuilder: (context, index) => const CustomerCardSkeleton(),
    );
  }
}

class CustomerCardSkeleton extends StatelessWidget {
  const CustomerCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Reference No Shimmer Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: appTheme.colorFFEDE7F6,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: ShimmerLine(width: 150, height: 16, borderRadius: 4),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShimmerLine(width: 120, height: 16, borderRadius: 4),
                      SizedBox(height: 8),
                      ShimmerLine(width: 100, height: 14, borderRadius: 4),
                    ],
                  ),
                ),
                ShimmerBox(width: 60, height: 24, borderRadius: BorderRadius.circular(20)),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: DottedLine(
              dashColor: appTheme.grey300,
              lineThickness: 1.5,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ShimmerLine(width: 180, height: 14, borderRadius: 4),
                Icon(Icons.arrow_forward_ios, size: 16, color: appTheme.grey500),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
