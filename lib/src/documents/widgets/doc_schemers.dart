import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

class DocumentGridSkeleton extends StatelessWidget {
  final int itemCount;

  const DocumentGridSkeleton({Key? key, this.itemCount = 6}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: itemCount,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.h,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.8,
      ),
      padding: EdgeInsets.only(bottom: 80.h),
      itemBuilder: (context, index) {
        return const DocumentCardSkeleton();
      },
    );
  }
}

class DocumentCardSkeleton extends StatelessWidget {
  const DocumentCardSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        border: Border.all(color: appTheme.colorFF3B0E79, width: 1.h),
        borderRadius: BorderRadius.circular(12.h),
      ),
      child: Column(
        children: [
          // Icon Placeholder with Gradient
          Container(
            height: 80.h,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  appTheme.colorFFFAF5FF,
                  appTheme.colorFFF3E8FF,
                ],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.h),
                topRight: Radius.circular(12.h),
              ),
            ),
          ),
          // Title, Date & Button placeholders
          Padding(
            padding: EdgeInsets.all(12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerLine(
                  width: double.infinity,
                  height: 14.h,
                  borderRadius: 6.h,
                ),
                SizedBox(height: 6.h),
                ShimmerLine(
                  width: 80.h,
                  height: 12.h,
                  borderRadius: 6.h,
                ),
                SizedBox(height: 28.h),
                ShimmerBox(
                  height: 30.h,
                  borderRadius: BorderRadius.circular(8.h),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
