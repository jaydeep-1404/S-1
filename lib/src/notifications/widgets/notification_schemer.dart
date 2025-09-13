import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/theme/theme_helper.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class NotificationSkeletonList extends StatelessWidget {
  const NotificationSkeletonList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: 3,
      separatorBuilder: (_, idx) => const SizedBox(height: 16),
      itemBuilder: (_, idx) => const NotificationItemSkeleton(),
    );
  }
}

class NotificationItemSkeleton extends StatelessWidget {
  const NotificationItemSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appTheme.white, // Direct access
        border: Border.all(color: appTheme.colorFFF9FAFB), // Direct access
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Placeholder
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ShimmerBox(
              width: 28,
              height: 28,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(width: 16),

          // Title & Description Placeholder
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ShimmerLine(width: 180, height: 16, borderRadius: 8),
                SizedBox(height: 8),
                ShimmerLine(width: double.infinity, height: 14, borderRadius: 8),
                SizedBox(height: 4),
                ShimmerLine(width: 140, height: 14, borderRadius: 8),
              ],
            ),
          ),
          const SizedBox(width: 16),

          // Time & Unread Dot Placeholder
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const ShimmerLine(width: 40, height: 12, borderRadius: 6),
              const SizedBox(height: 8),
              Container(
                height: 8,
                width: 8,
                decoration: BoxDecoration(
                  color: appTheme.grey300, // Direct access
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}