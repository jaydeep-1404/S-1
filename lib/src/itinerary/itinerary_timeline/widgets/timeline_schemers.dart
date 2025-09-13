import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sufalamtech_s_application_2/theme/theme_helper.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';
import 'package:timelines_plus/timelines_plus.dart';

class CustomerCompactSkeleton extends StatelessWidget {
  const CustomerCompactSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ShimmerCircle(size: 35),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerLine(width: 150, height: 14, borderRadius: 4),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Expanded(
                          child: ShimmerLine(width: double.infinity, height: 18, borderRadius: 4),
                        ),
                        const SizedBox(width: 8),
                        ShimmerLine(width: 100, height: 12, borderRadius: 4),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Divider(
            color: appTheme.colorFF90A4AE,
            thickness: 0.2,
            height: 16,
          ),
        ],
      ),
    );
  }
}

class TripHeaderSkeleton extends StatelessWidget {
  const TripHeaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 218,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _shimmerContainer(height: 20, width: 180, borderRadius: 4),
                const SizedBox(height: 7),
                _shimmerContainer(height: 14, width: 140, borderRadius: 4),
              ],
            ),
          ),
          _shimmerContainer(height: 80, width: 77, borderRadius: 10),
        ],
      ),
    );
  }

  Widget _shimmerContainer({
    required double height,
    required double width,
    double borderRadius = 8,
  }) {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: appTheme.grey300,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class TripTimelineSkeleton extends StatelessWidget {
  final int itemCount;

  const TripTimelineSkeleton({super.key, this.itemCount = 2});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        final bool showDateHeader = index == 0 || index % 3 == 0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showDateHeader) _buildDateHeaderSkeleton(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 60,
                    child: Center(
                      child: _shimmerContainer(width: 40, height: 16, radious: 8),
                    ),
                  ),
                  Expanded(
                    child: TimelineTile(
                      nodeAlign: TimelineNodeAlign.start,
                      node: TimelineNode(
                        indicator: _shimmerCircle(size: 32),
                        startConnector: index == 0 ? null : SolidLineConnector(color: appTheme.greyCustom),
                        endConnector: index == itemCount - 1 ? null : SolidLineConnector(color: appTheme.greyCustom),
                      ),
                      contents: _buildMessageCardSkeleton(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDateHeaderSkeleton() {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        width: double.infinity,
        color: appTheme.grey300,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.only(bottom: 8),
      ),
    );
  }

  Widget _buildMessageCardSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _shimmerContainer(width: 120, height: 16),
          const SizedBox(height: 8),
          _shimmerContainer(width: double.infinity, height: 12),
          const SizedBox(height: 6),
          _shimmerContainer(width: double.infinity, height: 12),
        ],
      ),
    );
  }

  Widget _shimmerContainer({
    required double width,
    required double height,
    double radious = 4,
  }) {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: appTheme.grey300,
          borderRadius: BorderRadius.circular(radious),
        ),
      ),
    );
  }

  Widget _shimmerCircle({required double size}) {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: appTheme.grey300,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
