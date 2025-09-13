import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/theme/theme_helper.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class StatInfoCardSkeleton extends StatelessWidget {
  const StatInfoCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: (size.width / 3) - 24,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 0),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          ShimmerBox(
            width: 35,
            height: 35,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          SizedBox(height: 12),
          ShimmerLine(
            width: 60,
            height: 20,
            borderRadius: 4,
          ),
          SizedBox(height: 4),
          ShimmerLine(
            width: 80,
            height: 10,
            borderRadius: 4,
          ),
          SizedBox(height: 3),
          ShimmerLine(
            width: 30,
            height: 10,
            borderRadius: 4,
          ),
        ],
      ),
    );
  }
}
