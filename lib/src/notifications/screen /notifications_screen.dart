import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/notifications/models/notifications_model.dart';
import 'package:sufalamtech_s_application_2/src/notifications/widgets/notification_schemer.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import '../../../core/app_export.dart';
import '../../../widgets/custom_popups.dart';
import '../provider/notifications_provider.dart';
import '../widgets/notification_item_widget.dart';
import '../../../../core/services/app_session_service.dart';

class NotificationsSrc extends StatefulWidget {
  const NotificationsSrc({Key? key}) : super(key: key);

  @override
  State<NotificationsSrc> createState() => _NotificationsSrcState();
}

class _NotificationsSrcState extends State<NotificationsSrc> {
  final session = AppSessionService();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<NotificationsProvider>().initialize();
    });

    _scrollController.addListener(() {
      final provider = context.read<NotificationsProvider>();
      if (!provider.isLoading &&
          _scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200) {
        provider.loadNextPage();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      appBar: _buildAppBar(),
      body: Consumer<NotificationsProvider>(
        builder: (context, provider, child) {

          if (provider.isInitialLoading || provider.isRefreshing) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: NotificationSkeletonList(),
            );
          }

          if (provider.notifications.isEmpty) {
            return _buildEmptyState(provider);
          }

          // Group into categories
          final todayItems = provider.notifications.where((n) => provider.getNotificationCategory(n.createdAt.toString()) == 'Today').toList();
          final yesterdayItems = provider.notifications.where((n) => provider.getNotificationCategory(n.createdAt.toString()) == 'Yesterday').toList();
          final earlierItems = provider.notifications.where((n) => provider.getNotificationCategory(n.createdAt.toString()) == 'Earlier').toList();

          // Flatten with headers
          final items = <dynamic>[];
          if (todayItems.isNotEmpty) {
            items.add('today_lbl'.tr(context));
            items.addAll(todayItems);
          }
          if (yesterdayItems.isNotEmpty) {
            items.add('yesterday_lbl'.tr(context));
            items.addAll(yesterdayItems);
          }
          if (earlierItems.isNotEmpty) {
            items.add('earlier_lbl'.tr(context));
            items.addAll(earlierItems);
          }

          return RefreshIndicator(
            onRefresh: () async {
              await provider.refreshNotifications();
            },
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              itemCount: items.length + (provider.isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == items.length) {
                  return NotificationItemSkeleton();
                }

                final item = items[index];
                if (item is String) {
                  return Padding(
                    padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
                    child: Text(
                      item,
                      style: TextStyleHelper.instance.body14Medium.copyWith(
                        color: appTheme.colorFF90A4AE,
                      ),
                    ),
                  );
                } else if (item is NotificationModel) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: NotificationItemWidget(
                      item: item,
                      session: session,
                      onTap: () {
                        openPopup(item);
                        provider.updateNotification(item.id?.toString() ?? "");
                      },
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }

  openPopup(NotificationModel item){
    final isUnread = item.isRead == false;
    final isPopup = item.event == "popup";
    final hasTourId = item.dropOf != null;

    if (isUnread && isPopup && hasTourId){
      session.openFeedback(context, item.tour_id.toString(),item.tour_name.toString());
      Future.delayed(Duration(seconds: 20),() {
        NavigatorService.goBack();
        session.openHelp(context);
      },);
    }
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: appTheme.colorFFF5F5F5,
      surfaceTintColor: appTheme.transparentCustom,
      elevation: 0,
      toolbarHeight: 55,
      leading: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BackButtonWidget(
          onTap: () => NavigatorService.goBack(),
        ),
      ),
      title: Text(
        "notifications_lbl".tr(context),
        style: TextStyleHelper.instance.title20MediumRoboto.copyWith(
          color: appTheme.colorFF2C3E50,
        ),
      ),
      centerTitle: true,
      actions: [
        // Padding(
        //   padding: EdgeInsets.all(16.h),
        //   child: InkWell(
        //     onTap: () {},
        //     child: CustomImageView(
        //       imagePath: ImageConstant.imgBell01BlueGray800,
        //       height: 24.h,
        //       width: 24.h,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildEmptyState(NotificationsProvider provider) {
    return RefreshIndicator(
      onRefresh: () async {
        await provider.refreshNotifications();
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(32.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_none,
                        size: 40.h, color: appTheme.colorFF2C3E50),
                    SizedBox(height: 16.h),
                    Text(
                      "no_notifications_lbl".tr(context),
                      style: TextStyleHelper.instance.title16SemiBoldRoboto.copyWith(
                        color: appTheme.colorFF2C3E50,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
