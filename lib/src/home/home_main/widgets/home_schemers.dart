import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class DidYouKnowSkeleton extends StatelessWidget {
  const DidYouKnowSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      ShimmerLine(width: 100, height: 14, borderRadius: 10),
                      SizedBox(height: 8),
                      ShimmerLine(width: double.infinity, height: 12, borderRadius: 10),
                      SizedBox(height: 6),
                      ShimmerLine(width: 120, height: 12, borderRadius: 10),
                    ],
                  ),
                  Row(
                    children: const [
                      ShimmerLine(width: 15, height: 5, borderRadius: 10),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 2),
                        child: ShimmerLine(width: 5, height: 5, borderRadius: 10),
                      ),
                      ShimmerLine(width: 5, height: 5, borderRadius: 10),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: ShimmerBox(
              width: double.infinity,
              height: double.infinity,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class YourNextTripSkeleton extends StatelessWidget {
  const YourNextTripSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.only(top: 16, bottom: 16, right: 16),
      decoration: BoxDecoration(
        color: appTheme.white,
        border: Border.all(color: appTheme.color336C757D),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(
                  width: 160,
                  height: 32,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: Column(
                    children: [
                      ShimmerPickupDetailLine(),
                      SizedBox(height: 12),
                      ShimmerPickupDetailLine(),
                      SizedBox(height: 12),
                      ShimmerPickupDetailLine(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const ShimmerLine(width: 80, height: 14, borderRadius: 10),
              const SizedBox(height: 8),
              Row(
                children: List.generate(
                  3,
                      (index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ShimmerBox(
                      width: 27,
                      height: 27,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ShimmerBox(width: 108, height: 30, borderRadius: BorderRadius.circular(8)),
            ],
          ),
        ],
      ),
    );
  }
}

class ShimmerPickupDetailLine extends StatelessWidget {
  const ShimmerPickupDetailLine({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ShimmerBox(width: 14, height: 14, borderRadius: BorderRadius.circular(10)),
        const SizedBox(width: 12),
        const ShimmerLine(width: 100, height: 14, borderRadius: 10),
      ],
    );
  }
}

class UpcomingActivitiesSkeletonList extends StatelessWidget {
  const UpcomingActivitiesSkeletonList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 185,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 2,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return const UpcomingActivityCardSkeleton();
        },
      ),
    );
  }
}

class UpcomingActivityCardSkeleton extends StatelessWidget {
  const UpcomingActivityCardSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310,
      height: 185,
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Shimmer.fromColors(
              baseColor: appTheme.grey200,
              highlightColor: appTheme.grey100,
              child: Container(
                width: 310,
                height: 185,
                color: appTheme.white,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 40,
                decoration: BoxDecoration(
                  color: appTheme.colorFFFFD101.withOpacity(0.85),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(9)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.centerLeft,
                child: ShimmerBox(width: 160, height: 16, borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ShimmerBox(width: 16, height: 16, borderRadius: BorderRadius.circular(4)),
                        const SizedBox(width: 12),
                        ShimmerBox(width: 80, height: 14, borderRadius: BorderRadius.circular(4)),
                        const SizedBox(width: 8),
                        CircleAvatar(radius: 2, backgroundColor: appTheme.grey200),
                        const SizedBox(width: 8),
                        ShimmerBox(width: 40, height: 14, borderRadius: BorderRadius.circular(4)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ShimmerBox(width: 16, height: 16, borderRadius: BorderRadius.circular(4)),
                        const SizedBox(width: 12),
                        ShimmerBox(width: 120, height: 14, borderRadius: BorderRadius.circular(4)),
                      ],
                    ),
                    const SizedBox(height: 15),
                    ShimmerBox(width: double.infinity, height: 1, borderRadius: BorderRadius.circular(0)),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.center,
                      child: ShimmerBox(width: 140, height: 16, borderRadius: BorderRadius.circular(8)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HorizontalCircleListShimmer extends StatelessWidget {
  final int itemCount;

  const HorizontalCircleListShimmer({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: itemCount,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Shimmer.fromColors(
                baseColor: appTheme.grey300,
                highlightColor: appTheme.grey100,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Shimmer.fromColors(
                baseColor: appTheme.grey300,
                highlightColor: appTheme.grey100,
                child: Container(
                  width: 61,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
