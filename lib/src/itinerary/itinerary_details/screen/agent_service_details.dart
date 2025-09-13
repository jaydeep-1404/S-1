

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/share_service.dart';
import 'package:sufalamtech_s_application_2/dummy_data/itinerary.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/widgets/service_timeline.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';
import '../../../../widgets/empty_states.dart';
import '../widgets/document_item_widget.dart';

class TourDetailsAgentSrc extends StatefulWidget {
  const TourDetailsAgentSrc({Key? key}) : super(key: key);

  @override
  State<TourDetailsAgentSrc> createState() => _TourDetailsAgentSrcState();
}

class _TourDetailsAgentSrcState extends State<TourDetailsAgentSrc> {
  TourItem? tourItem;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args != null && args is TourItem) {
        tourItem = args;
      } else {
        debugPrint('No TourItem argument passed!');
      }
      _initialized = true;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.h),
        child: Column(
          children: [
            _buildCheckInDetailsButton(),
            SizedBox(height: 16.h),
            _buildContactCardForAgent(),
            SizedBox(height: 16.h),
            _buildServiceDetails(),
            SizedBox(height: 16.h),
            _buildDocumentsSection(),
            SizedBox(height: 16.h),
            _buildTourSummery(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: appTheme.colorFFF5F5F5,
      surfaceTintColor: appTheme.transparentCustom,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BackButtonWidget(onTap: () => NavigatorService.goBack()),
      ),
      actions: [
        _buildAppBarAction(
          iconPath: ImageConstant.imgShare01,
          onTap: () async {
            if (tourItem != null){
              await MsgFormatAndSendService.shareTourMessageAgent(tour: tourItem!);
            }
          },
        ),
        // _buildAppBarAction(iconPath: ImageConstant.imgDotsvertical, onTap: () {}),
      ],
    );
  }

  Widget _buildAppBarAction({required String iconPath, required VoidCallback onTap, EdgeInsets? margin}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.h),
        margin: margin,
        child: CustomImageView(imagePath: iconPath, height: 24.h, width: 24.h),
      ),
    );
  }

  Widget _buildCheckInDetailsButton() {
    return CustomButtonExtended(
      childWidget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.img_white_profile,
            height: 14.h,
            width: 14.h,
            color: appTheme.whiteCustom,
          ),
          SizedBox(width: 8.h),
          Text(
            "customer_details_lbl".tr(context).toUpperCase(),
            style: TextStyleHelper.instance.body14SemiBoldRoboto.copyWith(
              color: appTheme.whiteCustom,
            ),
          ),
        ],
      ),
      variant: CustomButtonVariant.gradient,
      width: double.infinity,
      height: 36.h,
      borderRadius: BorderRadius.circular(8),
      onPressed: () {},
    );
  }

  Widget _buildContactCardForAgent() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(12.h),
      ),
      padding: EdgeInsets.all(16.h),
      child: Column(
        children: [
          _buildInfoRow(
            tourItem?.customerDetail?.name ?? "",
            tourItem?.customerPhone ?? "",
          ),
          SizedBox(height: 15.h),
          _buildReferenceNumber(),
        ],
      ),
    );
  }

  Widget _buildReferenceNumber() {
    if (tourItem?.suppliers.isNotEmpty ?? false){
      final supplyers = tourItem?.suppliers ?? [];
      return Container(
        decoration: BoxDecoration(
          color: appTheme.colorFFF3E8FF,
          borderRadius: BorderRadius.circular(8.h),
        ),
        padding: EdgeInsets.all(16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "reference_number_lbl".tr(context),
              style: TextStyleHelper.instance.body14.copyWith(color: appTheme.colorFF6B7280),
            ),
            SizedBox(height: 8.h),

            // Show multiple supplier codes in a column
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: supplyers.map((code) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          code.confirmationNumber,
                          style: TextStyleHelper.instance.title16Medium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: code.confirmationNumber));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Copied: ${code.confirmationNumber}'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        child: CustomImageView(
                          imagePath: ImageConstant.imgButton,
                          height: 40.h,
                          width: 40.h,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40.h,
          width: 40.h,
          child: Center(
            child: CustomImageView(imagePath: ImageConstant.img_call_icon_new_2),
          ),
        ),
        SizedBox(width: 16.h),

        // Wrap with Expanded so texts get proper width
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyleHelper.instance.title16Medium.copyWith(
                  fontSize: 14,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis, // Prevent overflow
              ),
              SizedBox(height: 2.h),
              Text(
                value.isEmpty ? "-" : value,
                style: TextStyleHelper.instance.title16Medium.copyWith(
                  fontSize: 13,
                  color: appTheme.colorFF6B7280,
                ),
                maxLines: 2, // Allow 2 lines for value
                overflow: TextOverflow.ellipsis,
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceDetails() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: appTheme.whiteCustom, borderRadius: BorderRadius.circular(12.h)),
      padding: EdgeInsets.all(16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("service_details_lbl".tr(context), style: TextStyleHelper.instance.title20MediumRoboto.copyWith(color: appTheme.colorFF2C3E50)),
          SimpleTextTimelineDocs(
            events: [
              TimelineEvent(
                label: "Pick-up",
                title: tourItem?.pickUpFrom?.name ?? "",
                description: tourItem?.pickUpLocation?.name ?? "",
              ),
              TimelineEvent(
                label: "Drop-of",
                title: tourItem?.dropOffTo?.name ?? "",
                description: tourItem?.dropOffLocation?.name ?? "",
              ),
            ],
            onIndicatorTap: (event) {},
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsSection() {
    final mediaList = tourItem?.media ?? [];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.circular(12.h),
      ),
      padding: EdgeInsets.all(16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "documents_lbl".tr(context),
            style: TextStyleHelper.instance.title20MediumRoboto.copyWith(color: appTheme.colorFF2C3E50),
          ),
          SizedBox(height: 10.h),
          if (mediaList.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: EmptyStatesMsg(msg: "No Documents",),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: mediaList.length,
              separatorBuilder: (_, __) => SizedBox(height: 16.h),
              itemBuilder: (context, index) => DocumentItemWidget(
                document: mediaList[index],
                enableView: false,
                enableDownload: false,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTourSummery() {
    final summery = tourItem?.tourImageUrl ?? "";
    if (summery.isNotEmpty){
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(12.h),
        ),
        padding: EdgeInsets.all(16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Tour Summery",
              style: TextStyleHelper.instance.title20MediumRoboto.copyWith(color: appTheme.colorFF2C3E50),
            ),
            Text("${summery}"),
            Text("${tourItem?.tour?.name}"),
            SizedBox(height: 10.h),
            DocumentItemWidget(
              document: Media(
                name: "${tourItem?.tour?.name} Summery",
                fileUrl: summery,
                id: "${tourItem?.tour?.id}",
              ),
              enableView: true,
              enableDownload: true,
            )
          ],
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }

}
