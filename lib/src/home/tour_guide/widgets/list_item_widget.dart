
import 'package:flutter/material.dart';
import '../../../../theme/text_style_helper.dart';
import '../../../../theme/theme_helper.dart';

class OptionItemsWidget extends StatelessWidget {
  final String iconPath;
  final String title;
  final String description;

  const OptionItemsWidget({
    super.key,
    required this.iconPath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: appTheme.colorFFFFD101,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Image.asset(
                iconPath,
                width: 25,
                height: 25,
                color: appTheme.colorFF3B0E79,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyleHelper.instance.body14SemiBold.copyWith(
                    color: appTheme.black,
                    fontSize: 14
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyleHelper.instance.body14.copyWith(
                    color: appTheme.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DescriptionTextBlock extends StatelessWidget {
  final String description;

  const DescriptionTextBlock({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
      child: Text(
        description,
        textAlign: TextAlign.center,
        style: TextStyleHelper.instance.body14SemiBoldRoboto.copyWith(
          color: appTheme.colorFF3B0E79,
          fontSize: 14,
        ),
      ),
    );
  }
}

class OptionScreenLblTxt extends StatelessWidget {
  final String? text;
  const OptionScreenLblTxt({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? "",
      style: TextStyleHelper.instance.body14.copyWith(
        color: appTheme.black,
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String message;
  final IconData? icon;

  const EmptyStateWidget({
    super.key,
    required this.message,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // if (icon != null)
          //   Icon(icon, size: 60, color: appTheme.colorFF90A4AE),
          const SizedBox(height: 12),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: appTheme.blackCustom,
              fontStyle: FontStyle.normal,
              fontWeight: FontWeight.bold
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}