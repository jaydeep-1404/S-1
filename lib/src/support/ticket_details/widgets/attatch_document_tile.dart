import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import '../../../../widgets/custom_image_view.dart';

class AttachedFileTile extends StatelessWidget {
  final String fileName;
  final String fileSize;
  final String contentType;
  final String fileUrl;
  final VoidCallback onDownload;

  const AttachedFileTile({
    Key? key,
    required this.fileName,
    required this.fileSize,
    required this.contentType,
    required this.fileUrl,
    required this.onDownload,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: appTheme.white,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(color: appTheme.gray100),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "attached_image_lbl".tr(context),
            style: TextStyle(
              color: appTheme.colorFF2C3E50,
              fontSize: 16.fSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: appTheme.colorFFE5E7EB,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: appTheme.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: appTheme.grey100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: /*_isImageFile(fileName)
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      fileUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.image_not_supported, size: 24, color: appTheme.grey400),
                    ),
                  )
                      : */CustomImageView(
                    imagePath: _isPdf(contentType)
                        ? ImageConstant.imgPdf2
                        : ImageConstant.imgGallery1, // fallback for other files
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fileName,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: appTheme.blackCustom.withOpacity(0.87),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fileSize,
                        style: TextStyle(
                          fontSize: 12,
                          color: appTheme.greyCustom,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: onDownload,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: CustomImageView(
                      imagePath: ImageConstant.imgVector,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  bool _isPdf(String contentType) {
    return contentType.toLowerCase() == 'application/pdf';
  }
}
