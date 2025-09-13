import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/app_export.dart';

class ChatSkeletonListWidget extends StatelessWidget {
  const ChatSkeletonListWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      itemCount: 8, // Number of loading bubbles
      separatorBuilder: (context, index) => SizedBox(height: 16),
      itemBuilder: (context, index) {
        bool isUser = index % 2 != 0; // Alternate Left & Right

        return Row(
          mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              child: Column(
                crossAxisAlignment:
                isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Shimmer.fromColors(
                    baseColor: appTheme.grey300,
                    highlightColor: appTheme.grey100,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isUser ? null : appTheme.white,
                        gradient: isUser
                            ? LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            appTheme.colorFF3C0E79,
                            appTheme.colorFF7600FD
                          ],
                        )
                            : null,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                          bottomLeft: Radius.circular(isUser ? 24 : 4),
                          bottomRight: Radius.circular(isUser ? 4 : 24),
                        ),
                      ),
                      child: Container(
                        width: isUser ? 150 : 180,
                        height: 14,
                        color: appTheme.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Shimmer.fromColors(
                    baseColor: appTheme.grey300,
                    highlightColor: appTheme.grey100,
                    child: Container(
                      width: 40,
                      height: 10,
                      decoration: BoxDecoration(
                        color: appTheme.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
