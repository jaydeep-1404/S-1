
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';

class HorizontalCircleList extends StatelessWidget {
  const HorizontalCircleList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    dynamic items = [
      {
        'label': 'Local Customs',
        'imagePath': ImageConstant.img_local_customs_manu,
        'onTap': ()=> NavigatorService.pushNamed(AppRoutes.cultureOptionSrc),
      },
      {
        'label': 'Getting Around',
        'imagePath': ImageConstant.img_getting_around_manu,
        'onTap': ()=> NavigatorService.pushNamed(AppRoutes.gettingAroundOptionSrc),
      },
      {
        'label': 'Food',
        'imagePath': ImageConstant.img_food_manu,
        'onTap': ()=> NavigatorService.pushNamed(AppRoutes.foodOptionSrc),
      },
      {
        'label': 'Shopping',
        'imagePath': ImageConstant.img_shopping_manu,
        'onTap': ()=> NavigatorService.pushNamed(AppRoutes.shoppingOptionSrc),
      },
      {
        'label': 'Night Life',
        'imagePath': ImageConstant.img_night_life_manu,
        'onTap': ()=> NavigatorService.pushNamed(AppRoutes.nightLifeOptionSrc),
      },
    ];

    return SizedBox(
      height: 110.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: item['onTap'] ?? (){},
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 45.h,
                  height: 45.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: appTheme.colorFFFFD101,
                  ),
                  child: Center(
                    child: CustomImageView(
                      height: 25.h,
                      width: 25.h,
                      color: appTheme.colorFF3B0E79,
                      imagePath: item['imagePath']!,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 61,
                  child: Text(
                    item['label']!,
                    textAlign: TextAlign.center,
                    style: TextStyleHelper.instance.body14MediumRoboto.copyWith(fontSize: 11),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
