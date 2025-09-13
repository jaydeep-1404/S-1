import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/app_export.dart';

class AllFAQSkeletonsPage extends StatelessWidget {
  const AllFAQSkeletonsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: List.generate(
          1,
              (idx) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: const FAQSkeletonListWidget(),
          ),
        ),
      ),
    );
  }
}

class FAQSkeletonListWidget extends StatelessWidget {
  const FAQSkeletonListWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      children: [
        _buildSectionTitleSkeleton(),
        const SizedBox(height: 16),
        ...List.generate(3, (_) => _buildFAQItemSkeleton(context)),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildSectionTitleSkeleton() {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Row(
        children: [
          Container(
            height: 16,
            width: 80,
            decoration: BoxDecoration(
              color: appTheme.white,
              borderRadius: BorderRadius.circular(5)
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItemSkeleton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Shimmer.fromColors(
        baseColor: appTheme.grey300,
        highlightColor: appTheme.grey100,
        child: Container(
          decoration: BoxDecoration(
            color: appTheme.white,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 14,
                width: double.infinity,
                color: appTheme.white,
              ),
              const SizedBox(height: 8),
              Container(
                height: 14,
                width: MediaQuery.of(context).size.width * 0.6,
                color: appTheme.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
