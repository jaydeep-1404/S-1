import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/model/things_model.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/widgets/activiti_item_widget.dart';
import 'package:sufalamtech_s_application_2/widgets/empty_states.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_image_view.dart';

class ActivitySrc extends StatelessWidget {
  const ActivitySrc({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the Todo object from arguments
    final todo = ModalRoute.of(context)?.settings.arguments as Todo?;

    if (todo == null) {
      return const Scaffold(
        body: Center(child: Text("No Todo found")),
      );
    }

    final segments = todo.segments ?? [];

    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: appTheme.transparentCustom,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BackButtonWidget(
            onTap: () => NavigatorService.goBack(),
          ),
        ),
        centerTitle: true,
        title: Text(
          "Activities",
          style: TextStyle(
            fontSize: 20.fSize,
            fontWeight: FontWeight.w500,
            color: appTheme.grey900,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () => NavigatorService.pushNamed(AppRoutes.notificationsSrc),
            child: Padding(
              padding: EdgeInsets.only(right: 16.h),
              child: CustomImageView(
                imagePath: ImageConstant.imgBell01BlueGray800,
                height: 24.h,
                width: 24.h,
              ),
            ),
          ),
        ],
      ),
      body: segments.isEmpty
          ? const Center(child: EmptyStatesMsg(msg: "No activities found"))
          : ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: segments.length,
        itemBuilder: (context, index) {
          final segment = segments[index];
          return Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 5),
            child: ActivityItemCard(
              title: segment.segmentName ?? "",
              subtitle: segment.segmentDesc ?? "",
              onTap: () {
                NavigatorService.pushNamed(
                  AppRoutes.activitiesDocumentsSrc,
                  arguments: segment.places,
                );
              },
            ),
          );
        },
      ),
    );
  }
}

