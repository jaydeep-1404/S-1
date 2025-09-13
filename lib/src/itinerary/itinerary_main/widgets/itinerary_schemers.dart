import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class ItineraryTripCardSkeleton extends StatelessWidget {
  final bool isAgent;

  const ItineraryTripCardSkeleton({Key? key, this.isAgent = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            if (isAgent) _agentProfileTile(),
            Row(
              children: [
                // Image Placeholder
                Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                // Text Placeholders
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShimmerLine(width: double.infinity, height: 16, borderRadius: 6),
                      SizedBox(height: 8),
                      ShimmerLine(width: 120, height: 14, borderRadius: 6),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          ShimmerLine(width: 14, height: 14, borderRadius: 4),
                          SizedBox(width: 8),
                          ShimmerLine(width: 80, height: 12, borderRadius: 6),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _agentProfileTile() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ShimmerCircle(size: 44),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerLine(width: double.infinity, height: 14, borderRadius: 4), // Booking ID Placeholder
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: ShimmerLine(width: double.infinity, height: 12, borderRadius: 4), // Customer Name Placeholder
                      ),
                      SizedBox(width: 8),
                      ShimmerLine(width: 80, height: 12, borderRadius: 4), // Phone Number Placeholder
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        Divider(
          color: Color(0xff90A4AE),
          thickness: 0.2,
          height: 16,
        ),
        SizedBox(height: 5),
      ],
    );
  }
}

// Past Records Skeleton Screen
class PastRecordsSkeleton extends StatelessWidget {
  final bool isAgent;

  const PastRecordsSkeleton({Key? key, this.isAgent = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(2, (index) => ItineraryTripCardSkeleton(isAgent: isAgent),),
    );
  }
}
