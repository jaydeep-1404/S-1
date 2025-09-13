import 'package:flutter/material.dart';

import '../../../theme/text_style_helper.dart';
import '../../../theme/theme_helper.dart';

class ActivityItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final void Function()? onTap;

  const ActivityItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap ?? (){},
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // Texts
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyleHelper.instance.body14Medium.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: appTheme.colorFF3B0E79,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyleHelper.instance.body14Regular.copyWith(
                        fontSize: 12,
                        color: appTheme.colorFF747688,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: appTheme.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
