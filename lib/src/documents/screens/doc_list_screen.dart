import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/src/documents/models/doc_args_model.dart';
import 'package:sufalamtech_s_application_2/src/documents/providers/doc_download_provider.dart';
import 'package:sufalamtech_s_application_2/src/documents/widgets/doc_schemers.dart';
import 'package:sufalamtech_s_application_2/widgets/common_header_container.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../../widgets/custom_image_view.dart';
import '../providers/docs_provider.dart';
import '../widgets/doc_card_widget.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({Key? key}) : super(key: key);

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  late ScrollController _scrollCtrl;
  late DocsProvider docsProvider;

  @override
  void initState() {
    super.initState();
    docsProvider = Provider.of<DocsProvider>(context, listen: false);
    docsProvider.initialize();
    _scrollCtrl = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    docsProvider.resetState();
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 100 &&
        !docsProvider.isLoadingMore  &&
        docsProvider.hasMoreData) {
      docsProvider.fetchDocs();
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("doc-src"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0) {
          // docsProvider.initialize();
        } else {
          // docsProvider.resetState();
        }
      },
      child: Scaffold(
        backgroundColor: appTheme.colorFFF5F5F5,
        body: Consumer<DocsProvider>(
          builder: (context, provider, child) {
            return Stack(
              children: [
                HeaderContainer(),
                Positioned(
                  left: 16.h,
                  right: 16.h,
                  child: _buildAppBar(provider),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 140.h, left: 16.h, right: 16.h),
                  child: RefreshIndicator(
                    onRefresh: () async {
                      await Provider.of<DocsProvider>(context, listen: false).refreshDocs();
                    },
                    child: _buildDocumentsGrid(provider),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppBar(DocsProvider provider) {
    return SafeArea(
      top: true,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButtonWidget(
                isWhite: true,
                onTap: () => Provider.of<BottomNavProvider>(context, listen: false).changeTab(1,context: context),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    "documents_lbl".tr(context),
                    style: TextStyleHelper.instance.title20Medium.copyWith(
                      color: appTheme.whiteCustom,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => NavigatorService.pushNamed(AppRoutes.notificationsSrc),
                child: CustomImageView(
                  imagePath: ImageConstant.imgBell01,
                  height: 24.h,
                  width: 24.h,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildTabNavigation(provider),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildTabNavigation(DocsProvider provider) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          provider.travelDocumentsModel.tabs?.length ?? 0,
              (index) {
            final tab = provider.travelDocumentsModel.tabs?[index] ?? '';
            final isSelected = index == provider.selectedTab;

            return Padding(
              padding: EdgeInsets.only(right: 8.h),
              child: GestureDetector(
                onTap: () {
                  provider.switchTab(index);
                  _scrollCtrl.jumpTo(0);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isSelected ? appTheme.whiteCustom : appTheme.colorFF3B0E79,
                    borderRadius: BorderRadius.circular(16.h),
                  ),
                  child: Text(
                    tab,
                    style: TextStyleHelper.instance.body14Regular.copyWith(
                      color: isSelected ? appTheme.blackCustom : appTheme.colorFFF5F5F5,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDocumentsGrid(DocsProvider provider) {
    final downloadProvider = context.read<DocDownloadProvider>();

    if (provider.isLoading && provider.filteredDocs.isEmpty) {
      return const DocumentGridSkeleton();
    }

    if (provider.isLoadingMore && provider.filteredDocs.isEmpty) {
      return const DocumentGridSkeleton();
    }

    if (!provider.isLoading && provider.filteredDocs.isEmpty) {
      return RefreshIndicator(
        onRefresh: () async {
          await Provider.of<DocsProvider>(context, listen: false).refreshDocs();
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.folder_open,
                      size: 40.h,
                      color: appTheme.colorFF2C3E50,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      "No Documents",
                      style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                        color: appTheme.colorFF2C3E50,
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

    return GridView.builder(
      controller: _scrollCtrl,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: provider.filteredDocs.length + (provider.isLoadingMore ? 2 : 0),
      padding: EdgeInsets.only(bottom: 80.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.h,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        if (index >= provider.filteredDocs.length) {
          return const DocumentCardSkeleton();
        }

        final document = provider.filteredDocs[index];
        final fileName = downloadProvider.getFileName(document.fileUrl.toString(), document.id);
        final fileType = downloadProvider.getFileType(document.fileUrl.toString());

        return DocumentCardWidget(
          name: document.displayName.toString(),
          date: document.tourDate.toString(),
          type: fileType,
          onDownload: () {
            downloadProvider.downloadDocument(
              context,
              document.fileUrl.toString(),
              fileName,
              document.id.toString(),
            );
          },
          onTap: () {
            NavigatorService.pushNamed(
              AppRoutes.documentsViewScreen,
              arguments: DocViewArguments(
                title: document.displayName.toString(),
                documentUrl: document.fileUrl.toString(),
                fileName: fileName,
                documentId: document.id.toString(),
              ),
            );
          },
        );
      },
    );
  }
}
