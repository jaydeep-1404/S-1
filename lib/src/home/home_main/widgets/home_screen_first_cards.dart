import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/model/trivia_item_model.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/home_schemers.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/home_screen_banner.dart';

class DidYouKnowModel {
  final String title;
  final String description;

  DidYouKnowModel({
    required this.title,
    required this.description,
  });
}

class DidYouKnowCardPager extends StatelessWidget {
  final List<TriviaItemModel> items;
  final bool isLoading;

  const DidYouKnowCardPager({
    Key? key,
    required this.items,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: const DidYouKnowSkeleton(),
      );
    }

    if (items.isEmpty){
      return SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: HorizontalCardPager(
        height: 160.h,
        cards: List.generate(items.length, (index) {
          final item = items[index];
          return Container(
            decoration: BoxDecoration(
              color: appTheme.white,
              borderRadius: BorderRadius.circular(16.h),
              boxShadow: [
                BoxShadow(
                  color: appTheme.black.withOpacity(0.10),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.h),
              child: Stack(
                children: [
                  Positioned(
                    right: 0,
                    top: 0,
                    child: CustomImageView(
                      imagePath: ImageConstant.imgDubaiskyline1,
                      height: 160.h,
                      width: 185.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    left: 16.h,
                    top: 16.h,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => LinearGradient(
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                                colors: [
                                  appTheme.colorFF3C0E79,
                                  appTheme.colorFF7600FD,
                                ],
                              ).createShader(bounds),
                              child: Text(
                                item.question,
                                style: TextStyleHelper.instance.heading18.copyWith(
                                  color: appTheme.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.h),
                            CustomImageView(
                              imagePath: ImageConstant.img25x20,
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          width: 195.h,
                          child: Text(
                            item.answer,
                            style: TextStyleHelper.instance.body14.copyWith(
                              color: appTheme.black,
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
