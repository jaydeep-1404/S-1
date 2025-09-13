import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/enums/common_enums.dart';
import 'package:sufalamtech_s_application_2/core/services/date_time_helper.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/provider/customer_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/agent_cards.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/greeting_schemmers.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/home_schemers.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/home_screen_first_cards.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/manu_options.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/pic_up_cards.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/serch_input.dart';
import 'package:sufalamtech_s_application_2/widgets/common_header_container.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/common_serch_field.dart';
import '../../../../widgets/custom_image_view.dart';
import '../provider/home_provider.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:visibility_detector/visibility_detector.dart';

class HomeSrc extends StatefulWidget {
  const HomeSrc({Key? key}) : super(key: key);

  @override
  State<HomeSrc> createState() => _HomeSrcState();
}

class _HomeSrcState extends State<HomeSrc> with RouteAware {
  late PageController _activityCtrl;
  final session = AppSessionService();
  late HomeProvider homeProvider;

  @override
  void initState() {
    super.initState();
    homeProvider = Provider.of<HomeProvider>(context, listen: false);
    Future.microtask(() {
      homeProvider.initialize();
      CalendarService.initCalendar(context);
    });
    _activityCtrl = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _activityCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("home-src"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0) {
          // homeProvider.initialize();
        } else {
          // homeProvider.resetState();
        }
      },
      child: Scaffold(
        backgroundColor: appTheme.colorFFF5F5F5,
        body: Consumer<HomeProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      homeProvider.initialize();
                      session.getLocationAndTempDetails();
                    },
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          _buildHeaderSection(provider),
                          _buildContentSection(provider),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderSection(HomeProvider provider) {
    return HeaderContainer(
      child: Column(
        children: [
          _buildAppBar(provider),
          SizedBox(height: 10.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildSearchBar(provider),
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildAppBar(HomeProvider provider) {
    if (session.userType.isAgent) {
      return SafeArea(
        top: true,
        child: provider.isProfileLoading ? GreetingShimmerAgent() : GreetingAndWeatherSectionAgent(
          userName: provider.profile?.name ?? '',
          temperature: session.userCurrentInfo?.temperature ?? '',
          location: session.userCurrentInfo?.location ?? '',
          // weatherIconPath: ImageConstant.img,
        ),
      );
    } else if (session.userType.isCustomer) {
      return SafeArea(
        top: true,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.imgMenu03,
                    height: 24.h,
                    width: 24.h,
                  ),
                  SizedBox(),
                  CustomImageView(
                    imagePath: ImageConstant.imgBell01,
                    height: 24.h,
                    width: 24.h,
                    onTap: () {
                      NavigatorService.pushNamed(AppRoutes.notificationsSrc);
                    },
                  ),
                ],
              ),
            ),
            provider.isProfileLoading ? GreetingShimmerCustomer() : GreetingAndWeatherSectionCustomer(
              greeting: DateTimeHelper.getGreeting(),
              userName: provider.profile?.name ?? '',
              temperature: session.userCurrentInfo?.temperature ?? '',
              location: session.userCurrentInfo?.location ?? '',
              // weatherIconPath: ImageConstant.img,
            ),
          ],
        ),
      );
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildContentSection(HomeProvider provider) {
    return Transform(
      transform: session.userType.isAgent
          ? Matrix4.translationValues(0, -90.h, 0)
          : Matrix4.translationValues(0, -60.h, 0),
      child: Container(
        margin: EdgeInsets.only(top: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFirstCardWidget(provider),
            SizedBox(height: 14.h),
            if (session.userType.isCustomer)...[
              provider.isLoading ? HorizontalCircleListShimmer() : HorizontalCircleList(),
            ],
            PickupInfoCard(provider: provider, session: session),
            SizedBox(height: 24.h),
            UpcomingActivitiesSection(
              provider: provider,
              pageController: _activityCtrl,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(HomeProvider provider) {
    if (session.userType.isAgent) {
      return AppBarSearchWidget(
        hintText: "agent_home_search_hint_lbl".tr(context),
        controller: provider.searchCtrl,
        onChanged: provider.onSearchChanged,
      );
    } else if (session.userType.isCustomer) {
      return AppBarSearchWidget(
        hintText: "search_lbl".tr(context),
        controller: provider.searchCtrl,
        onChanged: provider.onSearchChanged,
      );
    } else {
      return SizedBox.shrink();
    }
  }

  Widget _buildFirstCardWidget(HomeProvider provider) {
    if (session.userType.isAgent) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              StatInfoCard(
                image: ImageConstant.img_persons_purple,
                count: provider.agentStats?.customerCount.toString() ?? "-",
                label: "total_customers_lbl".tr(context),
                isLoading: provider.isStatsLoading,
                onTap: () {
                  Provider.of<CustomersProvider>(context, listen: false).setStatusFilter(null);
                  NavigatorService.pushNamed(AppRoutes.customerListPage);
                },
              ),
              StatInfoCard(
                image: ImageConstant.img_person_with_car,
                count: provider.agentStats?.activePackages.toString() ?? "-",
                label: "active_services_lbl".tr(context),
                isLoading: provider.isStatsLoading,
                onTap: () {
                  Provider.of<CustomersProvider>(context, listen: false).setStatusFilter(PackageStatus.ongoing);
                  NavigatorService.pushNamed(AppRoutes.customerListPage);
                },
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              StatInfoCard(
                image: ImageConstant.img_upcoming_service_clock,
                count: provider.agentStats?.upcomingPackages.toString() ?? "-",
                label: "upcoming_services_lbl".tr(context),
                isLoading: provider.isStatsLoading,
                onTap: () {
                  Provider.of<BottomNavProvider>(context, listen: false).changeTab(1, status: PackageStatus.upcoming, context: context);
                },
              ),
              StatInfoCard(
                image: ImageConstant.img_ok_purple,
                count: provider.agentStats?.completedPackages.toString() ?? "-",
                label: "completed_services_lbl".tr(context),
                isLoading: provider.isStatsLoading,
                onTap: () {
                  Provider.of<BottomNavProvider>(context, listen: false).changeTab(1, status: PackageStatus.completed, context: context);
                },
              ),
            ],
          ),
        ],
      );
    } else if (session.userType.isCustomer) {
      return DidYouKnowCardPager(
        isLoading: provider.isBannersLoading,
        items: provider.banners,
      );
    } else {
      return SizedBox.shrink();
    }
  }
}


