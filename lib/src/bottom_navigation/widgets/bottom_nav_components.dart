import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const BottomNavBar({
    Key? key,
    required this.selectedIndex,
    required this.onItemTapped,
  }) : super(key: key);

  Widget _buildBottomNavItem(String iconPath, String label, bool isActive) {

    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(vertical: isActive ? 8.h : 4.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImageView(
            imagePath: iconPath,
            height: 24.h,
            width: 24.h,
            color: isActive ? appTheme.colorFF3B0E79 : appTheme.colorFF90A4AE,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            style: TextStyleHelper.instance.body15.copyWith(
              color: isActive ? appTheme.colorFF3B0E79 : appTheme.colorFF90A4AE,
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String iconPath, String label) {
    final bool isActive = selectedIndex == index;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onItemTapped(index),
          splashColor: Colors.grey.withOpacity(0.1),
          highlightColor: Colors.transparent,
          child: _buildBottomNavItem(iconPath, label, isActive),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = AppSessionService();

    return Container(
      height: 72.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.white10,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, ImageConstant.img_home, "home_lbl".tr(context)),
          _buildNavItem(1, ImageConstant.imgRoute24x24, "itinerary_lbl".tr(context)),
          _buildNavItem(2, ImageConstant.imgFile02, "documents_lbl".tr(context)),
          if (session.userType.isCustomer)...[
            _buildNavItem(3, ImageConstant.img_things_to_do_icon, "things_to_do_lbl".tr(context)),
            _buildNavItem(4, ImageConstant.imgFi1660114, "support_lbl".tr(context)),
          ],
          if (session.userType.isAgent)...[
            _buildNavItem(3, ImageConstant.imgFi1660114, "support_lbl".tr(context)),
          ],
        ],
      ),
    );
  }
}
