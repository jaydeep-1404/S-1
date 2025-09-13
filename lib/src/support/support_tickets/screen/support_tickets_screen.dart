import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/support/support_tickets/widgets/my_tickets_schemer.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import 'package:sufalamtech_s_application_2/widgets/empty_states.dart';

import '../../../../core/app_export.dart';
import '../provider/recent_tickets_provider.dart';
import '../../support_main/widgets/ticket_item_widget.dart';

class SupportTicketsSrc extends StatefulWidget {
  const SupportTicketsSrc({Key? key}) : super(key: key);

  @override
  State<SupportTicketsSrc> createState() => _SupportTicketsSrcState();
}

class _SupportTicketsSrcState extends State<SupportTicketsSrc> {
  late final ScrollController _scrollController;
  final session = AppSessionService();

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController()
      ..addListener(_onScroll);

    Future.microtask(() {
      Provider.of<RecentTicketsProvider>(context, listen: false).initialize();
    });
  }

  void _onScroll() {
    final provider = Provider.of<RecentTicketsProvider>(context, listen: false);

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200 &&
        !provider.isLoading &&
        provider.hasMore) {
      provider.loadNextPage();
    }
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
      appBar: _buildAppBar(context),
      body: Consumer<RecentTicketsProvider>(
        builder: (context, provider, child) {
          if (provider.isInitialLoading && provider.supportTickets.isEmpty) {
            return const TicketsSkeletonList();
          }

          if (!provider.isLoading && provider.supportTickets.isEmpty) {
            return RefreshIndicator(
              onRefresh: () async => await provider.refresh(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: EmptyStatesMsg(msg: "No Tickets Found"),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => await provider.refresh(),
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              itemCount: provider.supportTickets.length + (provider.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < provider.supportTickets.length) {
                  final ticket = provider.supportTickets[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: TicketItemWidget(
                      ticket: ticket,
                      onTap: () => provider.onTicketTap(ticket),
                    ),
                  );
                } else {
                  return TicketItemSkeleton();
                }
              },
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomSection(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: appTheme.colorFFF5F5F5,
      surfaceTintColor: appTheme.transparentCustom,
      elevation: 0,
      leadingWidth: 56.h,
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BackButtonWidget(
          onTap: () => NavigatorService.goBack(),
        ),
      ),
      title: Text(
        "my_support_tickets_lbl".tr(context),
        style: TextStyle(
          color: appTheme.colorFF1F2937,
          fontSize: 20.fSize,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    return Container(
      color: appTheme.white,
      padding: EdgeInsets.all(16.h),
      child: SafeArea(
        child: GestureDetector(
          onTap: () {
            Provider.of<RecentTicketsProvider>(context, listen: false).onNewTicketTap();
          },
          child: Container(
            width: double.infinity,
            height: 48.h,
            decoration: BoxDecoration(
              color: appTheme.colorFF7C3AED,
              borderRadius: BorderRadius.circular(8.h),
            ),
            child: Center(
              child: Text(
                "new_ticket_lbl".tr(context),
                style: TextStyle(
                  color: appTheme.white,
                  fontSize: 16.fSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
