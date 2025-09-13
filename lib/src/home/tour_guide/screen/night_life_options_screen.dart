import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/provider/night_life_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/widgets/appbar_widget.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/widgets/list_item_widget.dart';
import 'package:sufalamtech_s_application_2/src/home/tour_guide/widgets/scheemer.dart';

class NightLifeOptionsSrc extends StatefulWidget {
  const NightLifeOptionsSrc({super.key});

  @override
  State<NightLifeOptionsSrc> createState() => _NightLifeOptionsSrcState();
}

class _NightLifeOptionsSrcState extends State<NightLifeOptionsSrc> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NightLifeOptionProvider>(context, listen: false).fetchData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomHeader(
            title: "high_end_nightlife_lbl".tr(context),
            buttonText: "elite_scenes_after_sunset_lbl".tr(context),
            backgroundImage: ImageConstant.img_tour_guide_5,
            onBackTap: () => NavigatorService.goBack(),
          ),
          Expanded(
            child: Consumer<NightLifeOptionProvider>(
              builder: (context, provider, child) {
                return RefreshIndicator(
                  onRefresh: () async {
                    await provider.fetchData();
                  },
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      OptionScreenLblTxt(text: provider.item?.description ?? "",),
                      provider.isLoading
                          ? const CultureInfoListShimmer()
                          : (provider.item == null || provider.item!.activities.isEmpty)
                          ? EmptyStateWidget(message: "no_data_lbl".tr(context),)
                          : ListView.separated(
                        itemCount: provider.item!.activities.length,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        separatorBuilder: (_, __) => Divider(color: appTheme.colorFF90A4AE),
                        itemBuilder: (context, index) {
                          final data = provider.item?.activities[index];
                          return OptionItemsWidget(
                            iconPath: ImageConstant.img_night_life_manu,
                            title: data?.name ?? "",
                            description: data?.description ?? "",
                          );
                        },
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          // DescriptionTextBlock(
          //   description: "Alcohol is served only in licensed venues, and drinking in public is prohibited.",
          // ),
        ],
      ),
    );
  }
}