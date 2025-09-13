import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import '../../../../widgets/custom_image_view.dart';

class CustomHeader extends StatelessWidget {
  final String title;
  final String buttonText;
  final VoidCallback onBackTap;
  final String? backgroundImage;

  const CustomHeader({
    super.key,
    required this.title,
    required this.buttonText,
    required this.onBackTap,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (backgroundImage != null)
              Image.asset(
                backgroundImage!,
                fit: BoxFit.fill,
              ),

            Container(
              decoration: BoxDecoration(),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SafeArea(
                    top: true,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: onBackTap,
                          child: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                        Text(
                          title,
                          style: TextStyleHelper.instance.body14Medium.copyWith(
                            color: appTheme.white,
                            fontSize: 16,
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
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class CustomHeader extends StatelessWidget {
//   final String title;
//   final String buttonText;
//   final VoidCallback onBackTap;
//   final VoidCallback onButtonTap;
//   final String? backgroundImage;
//
//   const CustomHeader({
//     super.key,
//     required this.title,
//     required this.buttonText,
//     required this.onBackTap,
//     required this.onButtonTap,
//     this.backgroundImage,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 180,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(40),
//           bottomRight: Radius.circular(40),
//         ),
//       ),
//       child: ClipRRect(
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(40),
//           bottomRight: Radius.circular(40),
//         ),
//         child: Stack(
//           fit: StackFit.passthrough,
//           children: [
//             // Background Image
//             if (backgroundImage != null)
//               Image.asset(
//                 backgroundImage!,
//                 fit: BoxFit.fill,
//               ),
//             // Gradient Overlay
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.black.withOpacity(0.4),
//                     Colors.transparent,
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   SafeArea(
//                     top: true,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         GestureDetector(
//                           onTap: onBackTap,
//                           child: const Icon(Icons.arrow_back, color: Colors.white),
//                         ),
//                         Text(
//                           title,
//                           style: TextStyleHelper.instance.body14Medium.copyWith(
//                             color: appTheme.white,
//                             fontSize: 16,
//                           ),
//                         ),
//                         const SizedBox(width: 24),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   ElevatedButton(
//                     onPressed: onButtonTap,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.blueAccent,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     child: Text(
//                       buttonText,
//                       style: TextStyleHelper.instance.body14SemiBoldRoboto.copyWith(
//                         color: appTheme.colorFF3B0E79,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
