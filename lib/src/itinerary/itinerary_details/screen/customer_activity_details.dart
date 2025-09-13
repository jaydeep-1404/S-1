import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/core/services/share_service.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/widgets/bottombar_widget.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';
import '../../../../core/app_export.dart';
import '../../../../core/services/map_service.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../../widgets/empty_states.dart';
import '../widgets/document_item_widget.dart';
import '../widgets/popup_widgets.dart';

class TourDetailsCustomerSrc extends StatefulWidget {
  const TourDetailsCustomerSrc({Key? key}) : super(key: key);

  @override
  State<TourDetailsCustomerSrc> createState() => _TourDetailsCustomerSrcState();
}

class _TourDetailsCustomerSrcState extends State<TourDetailsCustomerSrc> {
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
            _buildConfirmationSection(),
            SizedBox(height: 16.h),
            _buildAddressContactSection(),
            SizedBox(height: 16.h),
            _buildDocumentsSection(),
            SizedBox(height: 16.h),
            _buildTourSummery(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
      bottomSheet: BottomBarViewTimeline(
        onRateUsTap: () {
          showDialog(
            context: context,
            builder: (_) => RateUsPopup(
              tourId: tourItem?.tour?.id.toString() ?? "",
              tourName: tourItem?.tour?.name.toString() ?? "",
            ),
          );
        },
        onFeedbackTap: () {
          showDialog(
            context: context,
            builder: (_) => FeedbackFileUploadPopup(
              tourId: tourItem?.tour?.id.toString() ?? "",
            ),
          );
        },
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
        child: BackButtonWidget(
          onTap: () => NavigatorService.goBack(),
        ),
      ),
      actions: [
        _buildAppBarAction(
          iconPath: ImageConstant.imgShare01,
          onTap: () async {
            if (tourItem != null){
              await MsgFormatAndSendService.shareTourMessageCustomer(tour: tourItem!);
            }
          },
        ),
        // _buildAppBarAction(
        //   iconPath: ImageConstant.imgDotsvertical,
        //   onTap: () {},
        // ),
      ],
    );
  }

  Widget _buildAppBarAction({
    required String iconPath,
    required VoidCallback onTap,
    EdgeInsets? margin,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.h),
        margin: margin,
        child: CustomImageView(
          imagePath: iconPath,
          height: 24.h,
          width: 24.h,
        ),
      ),
    );
  }

  Widget _buildCheckInDetailsButton() {
    return CustomButtonExtended(
      childWidget: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.img_white_calender,
            height: 14.h,
            width: 14.h,
            color: appTheme.whiteCustom,
          ),
          SizedBox(width: 8.h),
          Text(
            "check_in_details_lbl".tr(context).toUpperCase(),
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

  Widget _buildConfirmationSection() {
    if (tourItem?.suppliers.isNotEmpty ?? false){
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(12.h),
        ),
        padding: EdgeInsets.all(16.h),
        child: Column(
          children: [
            _buildConfirmationNumbers(),
            // if (TourType.fromValue(tourItem?.event ?? "") == TourType.hotel)...[
            // if (tourItem?.checkInTime.isNotEmpty ?? false)...[
            //   SizedBox(height: 24.h),
            //   _buildInfoRow(
            //     "check_in_lbl".tr(context),
            //     '2025-09-10T20:00:00',
            //     // 'July 12, Sat – 15:00 GMT+3',
            //     ImageConstant.img_tour_event_hotel_checkIn_customer,
            //   ),
            // ],
            // if (tourItem?.checkOutTime.isNotEmpty ?? false)...[
            //   SizedBox(height: 24.h),
            //   _buildInfoRow(
            //     "check_out_lbl".tr(context),
            //     '2025-09-10T20:00:00',
            //     // 'July 15, Tue – 11:00 (3 nights)',
            //     ImageConstant.img_tour_event_hotel_checkout_customer,
            //   ),
            // ],
            // ]
          ],
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildConfirmationNumbers() {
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
              "confirmation_number_lbl".tr(context),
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

  Widget _buildInfoRow(String label, String value, String iconPath) {
    final date = DateTimeHelper.isoToShortDateWithDay(value);
    final time = DateTimeHelper.isoToLocalHm24(value);
    var dateTime = "$date - $time";

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40.h,
          width: 40.h,
          decoration: BoxDecoration(
            color: appTheme.colorFF581C87,
            borderRadius: BorderRadius.circular(20.h),
          ),
          child: Center(
            child: CustomImageView(
              imagePath: iconPath,
            ),
          ),
        ),
        SizedBox(width: 16.h),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyleHelper.instance.body14.copyWith(color: appTheme.colorFF6B7280)),
            SizedBox(height: 4.h),
            Text(dateTime, style: TextStyleHelper.instance.title16Medium),
          ],
        ),
      ],
    );
  }

  Widget _buildAddressContactSection() {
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
            "address_contact_lbl".tr(context),
            style: TextStyleHelper.instance.title20MediumRoboto.copyWith(
              color: appTheme.colorFF2C3E50,
              height: 1.2,
            ),
          ),
          SizedBox(height: 24.h),
          _buildIconTextWithAction(
            iconPath: ImageConstant.img_location_new_icon,
            text: tourItem?.pickUpLocation?.name ?? '',
            actionLabel: "open_in_maps_lbl".tr(context),
            actionIcon: ImageConstant.imgFramePurple90001,
            onActionTap: () async {
              await MapService.openGoogleMapsByAddress(
                context: context,
                address: tourItem?.pickUpLocation?.name ?? "",
              );
            },
          ),
          SizedBox(height: 24.h),
          _buildIconText(
            iconPath: ImageConstant.img_call_new_icon,
            label: "contact_lbl".tr(context),
            value: tourItem?.driverPhone ?? '',
          ),
        ],
      ),
    );
  }

  Widget _buildIconTextWithAction({
    required String iconPath,
    required String text,
    required String actionLabel,
    required String actionIcon,
    required VoidCallback onActionTap,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40.h,
          width: 40.h,
          decoration: BoxDecoration(
            color: appTheme.colorFFEDE7F6,
            borderRadius: BorderRadius.circular(20.h),
          ),
          child: Center(child: CustomImageView(imagePath: iconPath)),
        ),
        SizedBox(width: 16.h),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: TextStyleHelper.instance.body14.copyWith(height: 1.4)),
              SizedBox(height: 12.h),
              if (text.isNotEmpty)...[
                GestureDetector(
                  onTap: onActionTap,
                  child: Row(
                    children: [
                      CustomImageView(imagePath: actionIcon, height: 14.h, width: 16.h),
                      SizedBox(width: 8.h),
                      Text(actionLabel, style: TextStyleHelper.instance.body14Medium.copyWith(color: appTheme.colorFF581C87)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIconText({required String iconPath, required String label, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40.h,
          width: 40.h,
          decoration: BoxDecoration(
            color: appTheme.colorFFEDE7F6,
            borderRadius: BorderRadius.circular(20.h),
          ),
          child: Center(child: CustomImageView(imagePath: iconPath)),
        ),
        SizedBox(width: 16.h),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyleHelper.instance.body14.copyWith(
                  color: appTheme.colorFF6B7280,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                value.isEmpty ? "-" : value,
                style: TextStyleHelper.instance.title16Medium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
              ),
            ],
          ),
        ),
      ],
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
            style: TextStyleHelper.instance.title20MediumRoboto.copyWith(
              color: appTheme.colorFF2C3E50,
              height: 1.2,
            ),
          ),
          SizedBox(height: 24.h),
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
              itemBuilder: (context, index) => DocumentItemWidget(document: mediaList[index]),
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