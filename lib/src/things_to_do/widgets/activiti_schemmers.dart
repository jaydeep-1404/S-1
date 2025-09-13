import 'package:flutter/material.dart';

import '../../../widgets/schimmer.dart';

class ActivityItemCardSkeletonList extends StatelessWidget {
  final int itemCount;

  const ActivityItemCardSkeletonList({
    super.key,
    this.itemCount = 6,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: const ActivityItemCardSkeleton(),
      ),
    );
  }
}


class ActivityItemCardSkeleton extends StatelessWidget {
  const ActivityItemCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Left side shimmer (title + subtitle)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  ShimmerLine(
                    width: 120,
                    height: 14,
                    borderRadius: 6,
                  ),
                  SizedBox(height: 8),
                  ShimmerLine(
                    width: 200,
                    height: 12,
                    borderRadius: 6,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
