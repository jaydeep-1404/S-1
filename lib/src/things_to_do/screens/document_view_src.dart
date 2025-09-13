import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/documents/models/doc_args_model.dart';
import 'package:sufalamtech_s_application_2/src/documents/providers/doc_download_provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../core/services/share_service.dart';
import '../../../widgets/custom_button.dart';
import '../providers/rgt_data_provider.dart';
import '../widgets/whatsapp_button.dart';

class ActivityDocumentViewScreen extends StatefulWidget {
  const ActivityDocumentViewScreen({Key? key}) : super(key: key);

  @override
  State<ActivityDocumentViewScreen> createState() => _ActivityDocumentViewScreenState();
}

class _ActivityDocumentViewScreenState extends State<ActivityDocumentViewScreen> {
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
          context.read<RgtProvider>().loadRgt();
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
        backgroundColor: appTheme.whiteCustom,
        title: Text(
          args.name ?? "",
          style: TextStyleHelper.instance.title18SemiBold.copyWith(
            color: appTheme.blackCustom,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BackButtonWidget(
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
                color: appTheme.blackCustom,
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
              args.fileName,
              style: TextStyleHelper.instance.body16SemiBold.copyWith(
                color: appTheme.whiteCustom,
              ),
            ),
          ),
          Expanded(child: _buildDocumentViewer(args.documentUrl)),
          Consumer<RgtProvider>(
            builder: (context, rgtProvider, child) {
              if (rgtProvider.isLoading) {
                return CustomGreenButtonShimmer();
              }

              final rgt = rgtProvider.rgt;
              if (rgt == null) return const SizedBox();

              return CustomGreenButton(
                title: "I want to know more about",
                onTap: () async {
                  await OtherPlatformService.sendWhatsAppMessage(
                    context: context,
                    phone: "${rgt.countryCode}${rgt.phone}",
                    message: "Hello! I want to know more about ${args.name ?? ''}.",
                  );
                },
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildDocumentViewer(String url) {
    final provider = context.read<DocDownloadProvider>();

    if (provider.isPdf(url)) {
      return SfPdfViewer.network(url);
    } else if (provider.isImage(url)) {
      return Image.network(url, fit: BoxFit.contain);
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
