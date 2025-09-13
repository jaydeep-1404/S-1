import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/model/things_model.dart';
import 'package:sufalamtech_s_application_2/widgets/empty_states.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_image_view.dart';
import '../../documents/models/doc_args_model.dart';
import '../../documents/providers/doc_download_provider.dart';
import '../widgets/activity_view_item_widget.dart';

class ActivityDocumentsSrc extends StatelessWidget {
  const ActivityDocumentsSrc({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Place> places = ModalRoute.of(context)?.settings.arguments as List<Place>? ?? [];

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
          "Discover",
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
      body: places.isEmpty
          ? Center(child: EmptyStatesMsg(msg: "No places found.",),)
          : ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: places.length,
        separatorBuilder: (context, index) => const SizedBox(height: 5),
        itemBuilder: (context, index) {
          final place = places[index];
          final downloadProvider = context.read<DocDownloadProvider>();
          final fileName = downloadProvider.getFileName(place.document?.fileUrl.toString() ?? "", place.id);

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: ActivityViewItemWidget(
              title: place.placeName ?? "",
              subtitle: place.placeDesc ?? "",
              imageUrl: place.image?.fileUrl ?? "",
              onTap: () {

                NavigatorService.pushNamed(
                  AppRoutes.activitiesDocumentViewSrc,
                  arguments: DocViewArguments(
                    title: place.document?.name ?? "",
                    documentUrl: place.document?.fileUrl ?? "",
                    fileName: fileName,
                    documentId: place.document?.id ?? "",
                    name: place.document?.name,
                    phoneNo: "",
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}


