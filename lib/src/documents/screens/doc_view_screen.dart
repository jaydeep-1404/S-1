import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/documents/models/doc_args_model.dart';
import 'package:sufalamtech_s_application_2/src/documents/providers/doc_download_provider.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../../widgets/custom_image_view.dart';

class DocumentViewScreen extends StatefulWidget {
  const DocumentViewScreen({Key? key}) : super(key: key);

  @override
  State<DocumentViewScreen> createState() => _DocumentViewScreenState();
}

class _DocumentViewScreenState extends State<DocumentViewScreen> {
  late DocViewArguments args;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInitialized) {
      final docArgs = ModalRoute.of(context)?.settings.arguments;
      if (docArgs != null && docArgs is DocViewArguments) {
        args = docArgs;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.read<DocDownloadProvider>().loadDocument(
            args.documentUrl,
            args.fileName,
            args.documentId,
          );
        });
      } else {
        NavigatorService.goBack();
      }

      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DocDownloadProvider>();

    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      appBar: AppBar(
        backgroundColor: appTheme.colorFF3C0E79,
        title: Text(
          "voucher_lbl".tr(context),
          style: TextStyleHelper.instance.title18SemiBold.copyWith(
            color: appTheme.whiteCustom,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BackButtonWidget(
            isWhite: true,
            onTap: () => NavigatorService.goBack(),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10.h),
            child: GestureDetector(
              onTap: provider.isDownloading
                  ? null
                  : () => provider.shareDocument(
                context,
                args.documentUrl,
                args.title,
              ),
              child: CustomImageView(
                imagePath: ImageConstant.imgShare01,
                height: 24.h,
                width: 24.h,
                color: appTheme.whiteCustom,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: appTheme.colorFF2C3E50,
            padding: EdgeInsets.all(12.h),
            child: Text(
              args.title,
              style: TextStyleHelper.instance.body16SemiBold.copyWith(
                color: appTheme.whiteCustom,
              ),
            ),
          ),
          Expanded(child: _buildDocumentViewer(args.documentUrl)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 10.h),
            child: CustomButtonExtended(
              childWidget: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.imgVector,
                    height: 14.h,
                    width: 14.h,
                    color: appTheme.whiteCustom,
                  ),
                  SizedBox(width: 8.h),
                  Text(
                    "download_lbl".tr(context),
                    style: TextStyleHelper.instance.body14Regular.copyWith(
                      color: appTheme.whiteCustom,
                    ),
                  ),
                ],
              ),
              width: double.infinity,
              height: 45.h,
              borderRadius: BorderRadius.circular(8.h),
              isLoading: provider.isDownloading,
              isDisabled: provider.isDownloading,
              prefixWidget: Icon(
                Icons.download,
                color: appTheme.whiteCustom,
                size: 20,
              ),
              onPressed: provider.isDownloading
                  ? null
                  : () => provider.downloadDocument(
                context,
                args.documentUrl,
                args.fileName,
                args.documentId,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentViewer(String url) {
    final provider = context.read<DocDownloadProvider>();

    if (provider.isPdf(url)) {
      return SfPdfViewer.network(url);
    } else if (provider.isImage(url)) {
      return Image.network(
        url,
        fit: BoxFit.contain,
        // Handle invalid image data
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Text(
              "invalid_document_lbl".tr(context),
              style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                color: appTheme.colorFF2C3E50,
              ),
            ),
          );
        },
      );
    } else {
      return Center(
        child: Text(
          'unsupported_document_type_lbl'.tr(context),
          style: TextStyleHelper.instance.body14Regular.copyWith(
            color: appTheme.colorFF2C3E50,
          ),
        ),
      );
    }
  }
}
