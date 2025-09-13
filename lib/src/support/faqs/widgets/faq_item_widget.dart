import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/src/support/faqs/model/faq_model.dart';
import '../../../../core/app_export.dart';
import '../../../../widgets/custom_image_view.dart';

class FaqItemWidget extends StatelessWidget {
  final FaqRespDataModel faqItem;
  final bool isExpanded;
  final VoidCallback? onTap;

  const FaqItemWidget({
    Key? key,
    required this.faqItem,
    this.isExpanded = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appTheme.white,
        border: Border.all(color: appTheme.colorFFD1D5DB),
        borderRadius: BorderRadius.circular(12.h),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              color: Colors.transparent,
              padding: EdgeInsets.all(16.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      faqItem.question.trim(),
                      style: TextStyle(
                        fontSize: 16.fSize,
                        color: appTheme.colorFF1F2937,
                        height: 1.5,
                      ),
                    ),
                  ),
                  SizedBox(width: 16.h),
                  Transform.rotate(
                    angle: isExpanded ? 0 : 3.14159,
                    child: CustomImageView(
                      imagePath: ImageConstant.imgFrameBlueGray800,
                      height: 24.h,
                      width: 24.h,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: isExpanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            firstChild: Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(16.h, 0.h, 16.h, 16.h),
              child: Text(
                faqItem.answer.trim(),
                style: TextStyle(
                  fontSize: 14.fSize,
                  color: appTheme.colorFF1F2937,
                  height: 1.5,
                ),
              ),
            ),
            secondChild: const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
