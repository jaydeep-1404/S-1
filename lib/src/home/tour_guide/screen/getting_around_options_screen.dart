import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/getting_around_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/widgets/appbar_widget.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/widgets/list_item_widget.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/widgets/scheemer.dart';

class GreetingAroundOptionsSrc extends StatefulWidget {
  const GreetingAroundOptionsSrc({super.key});

  @override
  State<GreetingAroundOptionsSrc> createState() =>
      _GreetingAroundOptionsSrcState();
}

class _GreetingAroundOptionsSrcState extends State<GreetingAroundOptionsSrc> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GettingAroundOptionsProvider>(context, listen: false)
          .fetchData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<GettingAroundOptionsProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              CustomHeader(
                title: "getting_around_lbl".tr(context),
                buttonText: "move_around_lbl".tr(context),
                backgroundImage: ImageConstant.img_tour_guide_2,
                onBackTap: () => NavigatorService.goBack(),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    await provider.fetchData();
                  },
                  child: _buildContent(provider),
                ),
              ),
              DescriptionTextBlock(description: provider.item?.description ?? "",),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(GettingAroundOptionsProvider provider) {
    if (provider.isLoading) {
      return const CultureInfoListShimmer();
    }

    if (provider.item == null) {
      return EmptyStateWidget(message: "no_data_lbl".tr(context),);
    }

    return ListView.separated(
      itemCount: provider.item?.activities.length ?? 0,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      separatorBuilder: (_, __) => Divider(color: appTheme.colorFF90A4AE),
      itemBuilder: (context, index) {
        final data = provider.item?.activities[index];
        return OptionItemsWidget(
          iconPath: ImageConstant.img_night_life_manu,
          title: data?.name ?? "",
          description: data?.description ?? "",
        );
      },
    );
  }
}