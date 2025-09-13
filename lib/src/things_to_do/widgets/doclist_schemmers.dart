import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';

class ActivityViewItemSkeletonList extends StatelessWidget {
  final int itemCount;

  const ActivityViewItemSkeletonList({super.key, this.itemCount = 3});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: itemCount,
      separatorBuilder: (context, index) => const SizedBox(height: 5),
      itemBuilder: (context, index) => const Padding(
        padding: EdgeInsets.symmetric(vertical: 3),
        child: ActivityViewItemSkeleton(),
      ),
    );
  }
}

class ActivityViewItemSkeleton extends StatelessWidget {
  const ActivityViewItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: 160.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.grey.shade300,
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 18,
                    width: double.infinity,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 14,
                    width: 150,
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey,
              ),
              padding: const EdgeInsets.all(2),
              child: const Icon(
                Icons.keyboard_arrow_right_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

