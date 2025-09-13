import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../../../../dummy_data/itinerary.dart';

class SimpleTextTimelineDocs extends StatelessWidget {
  final List<TimelineEvent> events;
  final void Function(TimelineEvent event) onIndicatorTap;

  const SimpleTextTimelineDocs({
    super.key,
    required this.events,
    required this.onIndicatorTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: events.length,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final event = events[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TimelineTile(
                      nodeAlign: TimelineNodeAlign.start,
                      node: TimelineNode(
                        indicator: GestureDetector(
                          onTap: () => onIndicatorTap(event),
                          child: _buildIndicator(),
                        ),
                        startConnector: index == 0 ? null : SolidLineConnector(color: appTheme.greyCustom, thickness: 0.8,),
                        endConnector: index == events.length - 1 ? null : SolidLineConnector(color: appTheme.greyCustom, thickness: 0.8,),
                      ),
                      contents: GestureDetector(
                        onTap: () => onIndicatorTap(event),
                        child: _buildMessageCard(event.title ?? "", event.label,event.description ?? ""),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildIndicator() => Container(
    height: 15.h,
    width: 15.h,
    decoration: BoxDecoration(
      color: appTheme.colorFF3B0E79,
      borderRadius: BorderRadius.circular(16.h),
    ),
  );

  Widget _buildMessageCard(String title,String? label, String desc) => Padding(
    padding: EdgeInsets.only(left: 16.h, right: 16.h, top: 16.h, bottom: 16.h),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label ?? "",
          style: TextStyleHelper.instance.body14RegularRoboto
              .copyWith(color: appTheme.colorFF747688, height: 1.29),
        ),
        if (title.isNotEmpty)Text(
          title,
          style: TextStyleHelper.instance.title16SemiBoldRoboto
              .copyWith(color: appTheme.colorFF2C3E50),
        ),
        if (desc.isNotEmpty) ...[
          SizedBox(height: 1.h),
          Text(
            desc,
            style: TextStyleHelper.instance.body14RegularRoboto
                .copyWith(color: appTheme.colorFF747688, height: 1.29),
          ),
        ],
      ],
    ),
  );
}
