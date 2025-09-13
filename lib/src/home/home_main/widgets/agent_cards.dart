import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/home/home_main/widgets/agent_home_card.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';

class StatInfoCard extends StatelessWidget {
  final String image;
  final String count;
  final String label;
  final bool isLoading;
  final void Function()? onTap;

  const StatInfoCard({
    Key? key,
    required this.image,
    required this.count,
    required this.label,
    this.isLoading = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: isLoading ? (){} : onTap ?? () {},
      child: Container(
        width: (size.width / 2) - 20,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        decoration: BoxDecoration(
          color: appTheme.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isLoading
            ? StatInfoCardSkeleton()
            : Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: image,
              height: 35,
            ),
            SizedBox(height: 12.h),
            Text(
              count,
              style: TextStyleHelper.instance.title24Bold.copyWith(
                color: appTheme.colorFF2C3E50,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyleHelper.instance.body12Regular.copyWith(
                color: appTheme.colorFF6B7280,
                fontSize: 12,
              ),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}
