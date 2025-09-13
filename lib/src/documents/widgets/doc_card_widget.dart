import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../providers/doc_download_provider.dart';

class DocumentCardWidget extends StatelessWidget {
  final String? name;
  final String? date;
  final DocumentFileType? type;
  final VoidCallback? onTap;
  final VoidCallback? onDownload;

  const DocumentCardWidget({
    Key? key,
    required this.name,
    required this.date,
    required this.type,
    this.onTap,
    this.onDownload,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          border: Border.all(
            color: appTheme.colorFF3B0E79,
            width: 1.h,
          ),
          borderRadius: BorderRadius.circular(12.h),
        ),
        child: Column(
          children: [
            _buildIconSection(),
            _buildContentSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildIconSection() {
    return Container(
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
      child: Center(
        child: CustomImageView(
          imagePath: type == DocumentFileType.pdf ? ImageConstant.imgPdf2 : ImageConstant.imgGallery1,
          height: 38.h,
          width: 38.h,
        ),
      ),
    );
  }

  Widget _buildContentSection(context) {
    return Padding(
      padding: EdgeInsets.all(12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name ?? '',
            style: TextStyleHelper.instance.title16Medium.copyWith(
              color: appTheme.colorFF2C3E50,
              height: 1.25,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4.h),
          Text(
            DateTimeHelper.isoToLocalMonthDateYear(date),
            style: TextStyleHelper.instance.body12Regular.copyWith(
              color: appTheme.colorFF747688,
              height: 1.25,
            ),
          ),
          SizedBox(height: 12.h),
          GestureDetector(
            onTap: onDownload,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
              decoration: BoxDecoration(
                color: appTheme.colorFFF5F5F5,
                borderRadius: BorderRadius.circular(8.h),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.imgVector,
                    height: 14.h,
                    width: 14.h,
                  ),
                  SizedBox(width: 8.h),
                  Text(
                    "download_lbl".tr(context),
                    style: TextStyleHelper.instance.body14Regular.copyWith(
                      color: appTheme.blackCustom,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
