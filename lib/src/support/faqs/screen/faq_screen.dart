import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/provider/faq_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/widgets/faq_item_widget.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/widgets/faq_schemer.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';
import '../model/faq_model.dart';

class FaqSrc extends StatefulWidget {
  const FaqSrc({Key? key}) : super(key: key);

  @override
  State<FaqSrc> createState() => _FaqSrcState();
}

class _FaqSrcState extends State<FaqSrc> {
  final _scrollCtrl = ScrollController();
  late FaqProvider faqProvider;

  @override
  void initState() {
    super.initState();
    faqProvider = Provider.of<FaqProvider>(context, listen: false);
    Future.microtask(() => faqProvider.initialize());
    _scrollCtrl.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200 && !faqProvider.isLoadingMore && faqProvider.hasMore) {
      faqProvider.loadMoreFaqs();
    }
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.grey50,
      appBar: _buildCustomAppBar(context),
      body: Consumer<FaqProvider>(
        builder: (context, provider, _) {
          final groupedItems = _groupByType(provider.faqList);

          if (provider.isLoading) {
            return const AllFAQSkeletonsPage();
          }

          if (groupedItems.isEmpty) {
            return _buildEmptyState(provider);
          }

          return RefreshIndicator(
            onRefresh: () async {
              FocusScope.of(context).unfocus();
              await faqProvider.refreshData();
            },
            child: SingleChildScrollView(
              controller: _scrollCtrl,
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...groupedItems.entries.map((entry) {
                    final typeTitle = entry.key;
                    final items = entry.value;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          typeTitle,
                          style: TextStyle(
                            fontSize: 14.fSize,
                            fontWeight: FontWeight.w500,
                            color: appTheme.grey600,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: items.length,
                          separatorBuilder: (_, __) => SizedBox(height: 8.h),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            final expandindex = provider.faqList.indexWhere((e) => e.id == item.id);

                            return FaqItemWidget(
                              faqItem: item,
                              isExpanded: provider.isExpanded(expandindex),
                              onTap: () => provider.toggleFaq(expandindex),
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                      ],
                    );
                  }).toList(),

                  if (provider.hasMore && provider.isLoading)
                    Padding(
                      padding: EdgeInsets.only(top: 16.h, bottom: 32.h),
                      child: const FAQSkeletonListWidget(),
                    ),
                  SizedBox(height: 100.h,)
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  AppBar _buildCustomAppBar(BuildContext context) {
    return AppBar(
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
        "faqs_lbl".tr(context),
        style: TextStyle(
          fontSize: 20.fSize,
          fontWeight: FontWeight.w500,
          color: appTheme.grey900,
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () =>
              NavigatorService.pushNamed(AppRoutes.notificationsSrc),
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
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(64.h),
        child: _buildSearchBar(context),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Consumer<FaqProvider>(
      builder: (context, provider, _) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.h),
          height: 48.h,
          decoration: BoxDecoration(
            color: appTheme.white,
            border: Border.all(color: appTheme.grey400),
            borderRadius: BorderRadius.circular(8.h),
          ),
          child: Row(
            children: [
              SizedBox(width: 12.h),
              CustomImageView(
                imagePath:
                ImageConstant.imgMaterialsymbolssearchBlueGray800,
                height: 24.h,
                width: 24.h,
              ),
              SizedBox(width: 12.h),
              Expanded(
                child: TextField(
                  controller: provider.searchCtrl,
                  onChanged: provider.onSearchChanged,
                  decoration: InputDecoration(
                    hintText: "search_questions_lbl".tr(context),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.only(bottom: 5.h),
                    hintStyle: TextStyle(
                      fontSize: 16.fSize,
                      color: appTheme.grey600,
                    ),
                  ),
                  style: TextStyle(
                    fontSize: 16.fSize,
                    color: appTheme.grey900,
                  ),
                ),
              ),
              SizedBox(width: 16.h),
            ],
          ),
        );
      },
    );
  }

  Map<String, List<FaqRespDataModel>> _groupByType(List<FaqRespDataModel> items) {
    Map<String, List<FaqRespDataModel>> group = {};
    for (var i in items) {
      if (i.type.isEmpty) continue;
      group.putIfAbsent(i.type, () => []).add(i);
    }
    return group;
  }

  Widget _buildEmptyState(FaqProvider provider) {
    return RefreshIndicator(
      onRefresh: () async {
        FocusScope.of(context).unfocus();
        await faqProvider.refreshData();
        },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.7, // ensures centering
            child: Center(
              child: Text(
                "No FAQs Found",
                style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                  color: appTheme.colorFF2C3E50,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
