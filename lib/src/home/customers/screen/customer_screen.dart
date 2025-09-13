import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/provider/customer_provider.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/widgets/customer_card_widget.dart';
import 'package:sufalamtech_s_application_2/src/home/customers/widgets/customer_schemers.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/provider/itinerary_detail_provider.dart';
import 'package:sufalamtech_s_application_2/widgets/common_header_container.dart';
import 'package:sufalamtech_s_application_2/widgets/common_serch_field.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_button.dart';
import '../../../../widgets/custom_image_view.dart';

class CustomersSrc extends StatefulWidget {
  const CustomersSrc({Key? key}) : super(key: key);

  @override
  State<CustomersSrc> createState() => _CustomersSrcState();
}

class _CustomersSrcState extends State<CustomersSrc> {
  final ScrollController _scrollCtrl = ScrollController();
  late CustomersProvider homeListProvider;

  @override
  void initState() {
    super.initState();
    homeListProvider = Provider.of<CustomersProvider>(context, listen: false);
    Future.microtask(() => homeListProvider.initialize());
    _scrollCtrl.addListener(() {
      if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
        homeListProvider.loadMoreTrips();
      }
    });
  }

  @override
  void dispose() {
    homeListProvider.resetStates();
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.colorFFF5F5F5,
      body: Consumer<CustomersProvider>(
        builder: (context, provider, child) {
          return Stack(
            children: [
              const HeaderContainer(),

              Positioned(
                left: 16.h,
                right: 16.h,
                child: _buildAppBar(provider),
              ),

              Padding(
                padding: EdgeInsets.only(top: 140.h, left: 16.h, right: 16.h),
                child: RefreshIndicator(
                  onRefresh: () async => homeListProvider.refresh(),
                  child: _buildCustomersList(provider),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAppBar(CustomersProvider provider) {
    return SafeArea(
      top: true,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButtonWidget(
                isWhite: true,
                onTap: () => NavigatorService.goBack(),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    "my_customers_lbl".tr(context),
                    style: TextStyleHelper.instance.title20Medium.copyWith(color: Colors.white),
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
          SizedBox(height: 20),
          AppBarSearchWidget(
            hintText: "search_lbl".tr(context),
            controller: provider.searchCtrl,
            onChanged: provider.onSearchChanged,
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildCustomersList(CustomersProvider provider) {
    if (provider.isLoading && provider.tripList.isEmpty) {
      return const CustomerCardSkeletonList();
    }

    if (!provider.isLoading && provider.tripList.isEmpty) {
      return RefreshIndicator(
        onRefresh: () async => homeListProvider.refresh(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(
                child: Text(
                  "no_customers_lbl".tr(context),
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

    return ListView.builder(
      controller: _scrollCtrl,
      padding: EdgeInsets.only(top: 8.h, bottom: 80.h),
      itemCount: provider.tripList.length + (provider.hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < provider.tripList.length) {
          final customer = provider.tripList[index];
          return CustomerCard(
            referenceNo: customer.referenceNo,
            name: customer.customerName,
            phone: customer.customerPhone,
            tripName: customer.packageName,
            status: customer.packageStatus,
            onTap: () {
              Provider.of<TripDetailProvider>(context, listen: false).setId(customer.packageId.toString());
              NavigatorService.pushNamed(AppRoutes.timelineSrc);
              },
          );
        } else {
          return const CustomerCardSkeleton();
        }
      },
    );
  }
}