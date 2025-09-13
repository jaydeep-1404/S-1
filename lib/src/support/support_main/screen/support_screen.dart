
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/services/share_service.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/provider/recent_tickets_provider.dart';
import 'package:sufalamtech_s_application_2/src/support/support_main/widgets/ticket_item_widget.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/widgets/my_tickets_schemer.dart';
import 'package:sufalamtech_s_application_2/widgets/common_header_container.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../../../main.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../../widgets/empty_states.dart';
import '../../../things_to_do/providers/rgt_data_provider.dart';
import '../../../things_to_do/widgets/whatsapp_button.dart';
import '../provider/support_provider.dart';
import '../widgets/support_option_card_widget.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';

class SupportSrc extends StatefulWidget {
  const SupportSrc({Key? key}) : super(key: key);

  @override
  State<SupportSrc> createState() => _SupportSrcState();
}

class _SupportSrcState extends State<SupportSrc> with RouteAware {
  final session = AppSessionService();

  @override
  void initState() {
    super.initState();
    // Future.microtask(() => loadData());
  }

  void loadData(){
    Provider.of<RecentTicketsProvider>(context, listen: false).initialize();
    context.read<RgtProvider>().loadRgt();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    loadData();
    super.didPopNext();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("support-src"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0) {
          // loadData();
        } else {
          // Provider.of<RecentTicketsProvider>(context, listen: false).resetState();
        }
      },
      child: Scaffold(
        backgroundColor: appTheme.colorFFF5F5F5,
        body: Consumer<SupportProvider>(
          builder: (context, provider, child) {
            return Stack(
              children: [
                HeaderContainer(),
                Positioned(
                  left: 16.h,
                  right: 16.h,
                  child: _buildAppBar(),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 70.h),
                  child: RefreshIndicator(
                    onRefresh: () async {
                      loadData();
                    },
                    child: ListView(
                      padding: EdgeInsets.symmetric(horizontal: 16.h),
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 24.h),
                            Text(
                              "how_can_we_help_you_lbl".tr(context),
                              style: TextStyleHelper.instance.title20Medium.copyWith(color: appTheme.white),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              "choose_options_lbl".tr(context),
                              style: TextStyleHelper.instance.body14Regular.copyWith(color: appTheme.white),
                            ),
                            SizedBox(height: 20.h),
                          ],
                        ),
                        _buildSupportOptions(provider),
                        SizedBox(height: 16.h),
                        Consumer<RgtProvider>(
                          builder: (context, rgtProvider, child) {
                            if (rgtProvider.isLoading) {
                              return CustomGreenButtonShimmer();
                            }

                            final rgt = rgtProvider.rgt;
                            if (rgt == null) return const SizedBox.shrink();

                            return _buildWhatsappButton(
                              title: "Connect with your Point of Contact",
                              onTap: () async {
                                await OtherPlatformService.sendWhatsAppMessage(
                                  context: context,
                                  phone: "${rgt.countryCode}${rgt.phone}",
                                  message: "Hello! I want to know more",
                                );
                              },
                            );
                          },
                        ),
                        SizedBox(height: 24.h),
                        _buildRecentTicketsSection(),
                        SizedBox(height: 20.h),
                        _buildLogoutButton(),
                        SizedBox(height: 80.h),
                      ],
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

  // Fixed AppBar
  Widget _buildAppBar() {
    return SafeArea(
      top: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BackButtonWidget(
            isWhite: true,
            onTap: (){
              if (session.userType.isAgent){
                Provider.of<BottomNavProvider>(context, listen: false).changeTab(2, context: context);
              }
              if (session.userType.isCustomer){
                Provider.of<BottomNavProvider>(context, listen: false).changeTab(3, context: context);
              }
            },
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
    );
  }

  // Support Options List
  Widget _buildSupportOptions(SupportProvider provider) {
    return Column(
      children: provider.supportHelpCenterModel.supportOptions?.map((option) {
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: SupportOptionCardWidget(
            supportOption: option,
            onTap: () => provider.onSupportOptionTap(option),
          ),
        );
      }).toList() ?? [],
    );
  }


  // Recent Tickets List Section
  Widget _buildRecentTicketsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "recent_tickets_lbl".tr(context),
              style: TextStyleHelper.instance.title18SemiBold.copyWith(color: appTheme.black),
            ),
            GestureDetector(
              onTap: () {
                NavigatorService.pushNamed(AppRoutes.supportTicketsSrc);
              },
              child: Text(
                "show_all_lbl".tr(context),
                style: TextStyleHelper.instance.body14Medium,
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),

        Consumer<RecentTicketsProvider>(
          builder: (context, provider, child) {
            final recentTickets = provider.supportTickets;

            if (provider.isLoading && recentTickets.isEmpty) {
              return const TicketItemSkeleton();
            }

            if (!provider.isLoading && recentTickets.isEmpty) {
              return EmptyStatesMsg(msg: "No Tickets Found",);
            }

            return Column(
              children: recentTickets.take(2).map((ticket) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: TicketItemWidget(
                    ticket: ticket,
                    onTap: () => provider.onTicketTap(ticket),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // Logout Button
  Widget _buildLogoutButton() {
    return Consumer<SupportProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: provider.isLoggingOut ? null : () async => await provider.onLogoutPressed(context),
              child: Container(
                decoration: BoxDecoration(
                  color: appTheme.white,
                  border: Border.all(color: appTheme.redCustom, width: 1.h),
                  borderRadius: BorderRadius.circular(8.h),
                ),
                padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 40.h),
                child: provider.isLoggingOut
                    ? SizedBox(
                  height: 20.h,
                  width: 20.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.h,
                    color: appTheme.redCustom,
                  ),
                )
                    : Text(
                  "logout_lbl".tr(context),
                  textAlign: TextAlign.center,
                  style: TextStyleHelper.instance.title16Regular.copyWith(color: appTheme.black),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWhatsappButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [appTheme.colorFF57D163, appTheme.colorFF23B33A],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: ImageConstant.img_whatsapp_white_icon,
              height: 25,
              width: 25,
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyleHelper.instance.body14Regular.copyWith(
                color: appTheme.whiteCustom,
                fontWeight: FontWeight.bold,
                fontSize: 16.fSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
