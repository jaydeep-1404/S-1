import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/widgets/schimmer.dart';

import '../../../../core/app_export.dart';

class TicketsSkeletonList extends StatelessWidget {
  final int itemCount;

  const TicketsSkeletonList({
    Key? key,
    this.itemCount = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount,
      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) => const TicketItemSkeleton(),
    );
  }
}

class TicketItemSkeleton extends StatelessWidget {
  const TicketItemSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(12.h),
        boxShadow: [
          BoxShadow(
            color: appTheme.black.withAlpha(13),
            blurRadius: 8.h,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title & Ticket ID Row
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    ShimmerLine(width: 120, height: 14, borderRadius: 8),
                    SizedBox(height: 6),
                    ShimmerLine(width: 80, height: 12, borderRadius: 8),
                  ],
                ),
              ),
              ShimmerBox(
                width: 8,
                height: 14,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Created Date & Status Badge Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const ShimmerLine(width: 80, height: 12, borderRadius: 6),
              ShimmerBox(
                width: 60,
                height: 20,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
