import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../documents/models/doc_args_model.dart';
import '../../../documents/providers/doc_download_provider.dart';

class DocumentItemWidget extends StatelessWidget {
  final Media? document;

  /// NEW: control buttons
  final bool enableView;
  final bool enableDownload;

  const DocumentItemWidget({
    Key? key,
    required this.document,
    this.enableView = true,
    this.enableDownload = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DocDownloadProvider>(context, listen: false);

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: appTheme.colorFFE5E7EB,
          width: 1.h,
        ),
        borderRadius: BorderRadius.circular(8.h),
      ),
      padding: EdgeInsets.all(12.h),
      child: Row(
        children: [
          _buildDocumentIcon(provider),
          SizedBox(width: 12.h),
          _buildDocumentDetails(provider),
          if (enableView) _buildViewButton(context, provider),
          if (enableDownload) ...[
            SizedBox(width: 8.h),
            _buildDownloadButton(context, provider),
          ],
        ],
      ),
    );
  }

  Widget _buildDocumentIcon(DocDownloadProvider downloadProvider) {
    final isPdf = downloadProvider.isPdf(document?.fileUrl ?? '');

    return Container(
      height: 40.h,
      width: 40.h,
      decoration: BoxDecoration(
        color: appTheme.colorFFEDE7F6,
        borderRadius: BorderRadius.circular(8.h),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: isPdf ? ImageConstant.imgPdf2 : ImageConstant.imgGallery1,
          height: 24.h,
          width: 24.h,
        ),
      ),
    );
  }

  Widget _buildDocumentDetails(DocDownloadProvider downloadProvider) {
    final docName = downloadProvider.isPdf(document?.fileUrl ?? '') ? "Pdf Document" : "Image Document";

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            document?.name ?? '',
            style: TextStyleHelper.instance.title16Medium.copyWith(
              color: appTheme.colorFF1F2937,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            docName,
            style: TextStyleHelper.instance.body14.copyWith(
              color: appTheme.colorFF6B7280,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewButton(BuildContext context, DocDownloadProvider downloadProvider) {
    return GestureDetector(
      onTap: () {
        final fileName = "${document?.name}.${downloadProvider.isPdf(document?.fileUrl ?? '') ? 'pdf' : 'jpg'}";
        NavigatorService.pushNamed(
          AppRoutes.documentsViewScreen,
          arguments: DocViewArguments(
            title: document?.name ?? '',
            documentUrl: document?.fileUrl ?? '',
            fileName: fileName,
            documentId: document?.id ?? '',
          ),
        );
      },
      child: CustomImageView(
        imagePath: ImageConstant.imgButtonBlueGray800,
        height: 40.h,
        width: 40.h,
      ),
    );
  }

  Widget _buildDownloadButton(BuildContext context, DocDownloadProvider downloadProvider) {
    return GestureDetector(
      onTap: () {
        final docName = "${document?.name}.${downloadProvider.isPdf(document?.fileUrl ?? '') ? 'pdf' : 'jpg'}";
        downloadProvider.downloadDocument(
          context,
          document?.fileUrl ?? '',
          docName,
          document?.id ?? '',
        );
      },
      child: CustomImageView(
        imagePath: ImageConstant.imgButtonBlueGray80040x40,
        height: 40.h,
        width: 40.h,
      ),
    );
  }
}
