import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class TicketInfoCardSkeleton extends StatelessWidget {
  const TicketInfoCardSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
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
          // Title Row
          const ShimmerLine(width: 180, height: 16, borderRadius: 8),
          SizedBox(height: 12.h),

          // Ticket Number Row
          const ShimmerLine(width: 100, height: 14, borderRadius: 8),
          SizedBox(height: 12.h),

          // Info Rows
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              ShimmerLine(width: 100, height: 14, borderRadius: 6),
              ShimmerLine(width: 80, height: 14, borderRadius: 6),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              ShimmerLine(width: 100, height: 14, borderRadius: 6),
              ShimmerLine(width: 80, height: 14, borderRadius: 6),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              ShimmerLine(width: 100, height: 14, borderRadius: 6),
              ShimmerLine(width: 80, height: 25, borderRadius: 20),
            ],
          ),
        ],
      ),
    );
  }
}

class YourQueryCardSkeleton extends StatelessWidget {
  const YourQueryCardSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
        boxShadow: [
          BoxShadow(
            color: appTheme.black.withAlpha(13),
            blurRadius: 4.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title placeholder
          const ShimmerLine(width: 120, height: 16, borderRadius: 8),
          SizedBox(height: 10.h),

          // Query text placeholder
          Container(
            width: double.maxFinite,
            padding: EdgeInsets.all(12.h),
            decoration: BoxDecoration(
              color: appTheme.colorFFEDE7F6,
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ShimmerLine(width: double.infinity, height: 14, borderRadius: 6),
                SizedBox(height: 6),
                ShimmerLine(width: 180, height: 14, borderRadius: 6),
              ],
            ),
          ),
          SizedBox(height: 8.h),

          // Timestamp placeholder
          const ShimmerLine(width: 60, height: 12, borderRadius: 6),
        ],
      ),
    );
  }
}

class SupportResponseCardSkeleton extends StatelessWidget {
  final int itemCount;

  const SupportResponseCardSkeleton({Key? key, this.itemCount = 2})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
        boxShadow: [
          BoxShadow(
            color: appTheme.black.withAlpha(13),
            blurRadius: 4.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header shimmer
          const ShimmerLine(width: 150, height: 16, borderRadius: 8),
          SizedBox(height: 16.h),

          // List of messages placeholders
          ...List.generate(itemCount, (index) {
            return Column(
              children: [
                // Message box shimmer
                Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.all(12.h),
                  margin: EdgeInsets.only(bottom: 5.h),
                  decoration: BoxDecoration(
                    color: appTheme.colorFFEDE7F6,
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      ShimmerLine(width: double.infinity, height: 14, borderRadius: 6),
                      SizedBox(height: 6),
                      ShimmerLine(width: 200, height: 14, borderRadius: 6),
                    ],
                  ),
                ),
                // Name and time placeholders
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    ShimmerLine(width: 100, height: 12, borderRadius: 6),
                    ShimmerLine(width: 60, height: 12, borderRadius: 6),
                  ],
                ),
                SizedBox(height: 16.h),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class TimelineCardSkeleton extends StatelessWidget {
  final int itemCount;

  const TimelineCardSkeleton({Key? key, this.itemCount = 3}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
        boxShadow: [
          BoxShadow(
            color: appTheme.black.withAlpha(13),
            blurRadius: 4.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header shimmer
          const ShimmerLine(width: 120, height: 16, borderRadius: 8),
          SizedBox(height: 16.h),

          // Timeline items placeholders
          ...List.generate(itemCount, (index) {
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Circle placeholder
                    ShimmerBox(
                      width: 12.h,
                      height: 12.h,
                      borderRadius: BorderRadius.circular(8.h),
                    ),
                    SizedBox(width: 16.h),
                    // Title & time shimmer
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          ShimmerLine(width: double.infinity, height: 14, borderRadius: 6),
                          SizedBox(height: 4),
                          ShimmerLine(width: 80, height: 12, borderRadius: 6),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class AttachedFileTileSkeleton extends StatelessWidget {
  const AttachedFileTileSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
        boxShadow: [
          BoxShadow(
              color: appTheme.black.withAlpha(13),
              blurRadius: 4.h,
              offset: Offset(0, 2.h)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header shimmer
          const ShimmerLine(width: 120, height: 16, borderRadius: 8),
          SizedBox(height: 10.h),

          // File row shimmer
          Container(
            padding: EdgeInsets.all(12.h),
            decoration: BoxDecoration(
              color: appTheme.colorFFE5E7EB,
              borderRadius: BorderRadius.circular(12.h),
            ),
            child: Row(
              children: [
                // File icon placeholder
                const ShimmerBox(
                  width: 40,
                  height: 40,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                SizedBox(width: 12.h),
                // File name & size
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      ShimmerLine(width: double.infinity, height: 14, borderRadius: 6),
                      SizedBox(height: 4),
                      ShimmerLine(width: 80, height: 12, borderRadius: 6),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

