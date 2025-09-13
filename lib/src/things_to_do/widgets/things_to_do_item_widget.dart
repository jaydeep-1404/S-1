import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';

class ThingsToDoItemWidget extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final VoidCallback? onTap;

  const ThingsToDoItemWidget({
    super.key,
    required this.imageUrl,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 105.h,
        margin: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: hasImage ? null : Colors.grey[300],
          image: hasImage
              ? DecorationImage(
            image: NetworkImage(imageUrl!),
            fit: BoxFit.cover,
          )
              : null,
        ),
        child: Stack(
          children: [
            // Bottom overlay row
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left text
                    Text(
                      title,
                      style: TextStyleHelper.instance.body14Medium.copyWith(
                        fontSize: 13.fSize,
                        color: appTheme.grey800,
                      ),
                    ),

                    // Right icon
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 15.h,
                      color: appTheme.grey800,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ThingsToDoShimmerList extends StatelessWidget {
  const ThingsToDoShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 10),
      itemCount: 3, // Three shimmer items
      itemBuilder: (context, index) => const ThingsToDoItemShimmer(),
    );
  }
}

class ThingsToDoItemShimmer extends StatelessWidget {
  const ThingsToDoItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 105.h,
      margin: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey[300],
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Stack(
          children: [
            // Simulate image
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.grey[300],
              ),
            ),

            // Bottom overlay row
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  color: Colors.grey[300],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left text placeholder
                    Container(
                      width: 120,
                      height: 14.h,
                      color: Colors.grey[300],
                    ),

                    // Right icon placeholder
                    Container(
                      width: 15.h,
                      height: 15.h,
                      color: Colors.grey[300],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}