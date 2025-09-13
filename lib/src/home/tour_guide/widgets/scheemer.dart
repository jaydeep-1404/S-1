import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class CultureInfoListShimmer extends StatelessWidget {
  final int itemCount;

  const CultureInfoListShimmer({
    super.key,
    this.itemCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (_, __) => Divider(color: Colors.grey,),
      itemBuilder: (context, index) {
        return CultureInfoItemShimmer();
      },
    );
  }
}

class CultureInfoItemShimmer extends StatelessWidget {
  const CultureInfoItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ShimmerCircle(size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                ShimmerLine(
                  width: 120,
                  height: 14,
                  borderRadius: 4,
                ),
                SizedBox(height: 8),
                ShimmerLine(
                  width: double.infinity,
                  height: 12,
                  borderRadius: 4,
                ),
                SizedBox(height: 4),
                ShimmerLine(
                  width: double.infinity,
                  height: 12,
                  borderRadius: 4,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
