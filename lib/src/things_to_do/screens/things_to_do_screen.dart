import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/things_to_do/widgets/things_to_do_item_widget.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../bottom_navigation/provider/bottom_nav_provider.dart';
import '../providers/activity_provider.dart';
import '../../../widgets/custom_image_view.dart';
import '../../../widgets/custom_button.dart';

class ThingsToDoScreen extends StatefulWidget {
  const ThingsToDoScreen({super.key});

  @override
  State<ThingsToDoScreen> createState() => _ThingsToDoScreenState();
}

class _ThingsToDoScreenState extends State<ThingsToDoScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = Provider.of<ActivityProvider>(context, listen: false);
      provider.loadTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("things-to-do-src"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0) {
          // Provider.of<ActivityProvider>(context, listen: false).initialize();
        } else {
          // Provider.of<ActivityProvider>(context, listen: false).resetState();
        }
      },
      child: Scaffold(
        backgroundColor: appTheme.colorFFF5F5F5,
        body: Stack(
          children: [
            // Background image
            Container(
              height: MediaQuery.of(context).size.height / 2.1,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24.h),
                ),
                image: DecorationImage(
                  image: AssetImage(ImageConstant.img_dubai_burj_khalifa),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // AppBar
            Positioned(
              left: 16.h,
              right: 16.h,
              top: 10.h,
              child: _buildAppBar(),
            ),

            // Body Content
            Padding(
              padding: EdgeInsets.only(top: 130.h),
              child: Column(
                children: [
                  // Header text image
                  Image.asset(
                    ImageConstant.img_things_to_do_text,
                    height: 22,
                  ),

                  // List of todos
                  Expanded(
                    child: Consumer<ActivityProvider>(
                      builder: (context, provider, child) {
                        if (provider.isLoading) {
                          return const ThingsToDoShimmerList();
                        }

                        if (provider.todos.isEmpty) {
                          return RefreshIndicator(
                            onRefresh: provider.initialize,
                            child: ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                SizedBox(
                                  height: MediaQuery.of(context).size.height * 0.7, // ensures center
                                  child: Center(
                                    child: Text(
                                      "Empty",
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

                        return RefreshIndicator(
                          onRefresh: provider.initialize,
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            itemCount: provider.todos.length,
                            itemBuilder: (context, index) {
                              final todo = provider.todos[index];
                              return ThingsToDoItemWidget(
                                imageUrl: todo.image?.fileUrl,
                                title: todo.todoType ?? "",
                                onTap: () {
                                  NavigatorService.pushNamed(AppRoutes.activitiesSrc, arguments: todo,);
                                },
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // AppBar Widget
  Widget _buildAppBar() {
    return SafeArea(
      top: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BackButtonWidget(
            isWhite: true,
            onTap: () => Provider.of<BottomNavProvider>(context, listen: false).changeTab(2, context: context),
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
}
