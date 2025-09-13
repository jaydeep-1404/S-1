
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';
import 'package:sufalamtech_s_application_2/core/extensions/common_extensions.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/bottom_navigation/provider/bottom_nav_provider.dart';
import 'package:sufalamtech_s_application_2/widgets/custom_image_view.dart';

import '../src/itinerary/itinerary_details/widgets/popup_widgets.dart';

class PopupHelper {
  static void showHelpPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => HelpPopup(),
    );
  }

  static void showFeedbackPopup(BuildContext context, {tourId, tourName}) {
    showDialog(
      context: context,
      builder: (_) => FeedbackPopup(tourId: tourId,tourName: tourName,),
    );
  }
}



/// HELP POPUP

class HelpPopup extends StatelessWidget {
  HelpPopup({Key? key}) : super(key: key);
  final session = AppSessionService();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double dialogWidth = screenWidth > 420 ? 400 : screenWidth * 0.9;

    return Dialog(
      backgroundColor: appTheme.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: dialogWidth,
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.img_help_hands,
                    height: 70,
                    width: 70,
                  ),
                  Text(
                    "we_are_here_for_you_lbl".tr(context),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: appTheme.colorFF2C3E50,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                   Text(
                    "having_great_time_message_lbl".tr(context),
                    style: TextStyle(
                      fontSize: 14,
                      color: appTheme.colorFF747688,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: appTheme.colorFF3C0071,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (session.userType.isAgent){
                          Navigator.of(context).pop();
                          Provider.of<BottomNavProvider>(context, listen: false).changeTab(3, context: context);
                        }
                        if (session.userType.isCustomer){
                          Navigator.of(context).pop();
                          Provider.of<BottomNavProvider>(context, listen: false).changeTab(4, context: context);
                        }
                      },
                      child: Text(
                        "get_help_btn_lbl".tr(context),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: appTheme.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: appTheme.colorFFF0F0F0,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(8),
                  child: const Icon(Icons.close, size: 20, color: Colors.black54),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



/// FEEDBACK POPUP

class FeedbackPopup extends StatelessWidget {
  final String tourId;
  final String tourName;
  FeedbackPopup({Key? key, required this.tourId, required this.tourName}) : super(key: key);
  final session = AppSessionService();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double dialogWidth = screenWidth > 420 ? 400 : screenWidth * 0.9;

    return Dialog(
      backgroundColor: appTheme.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: dialogWidth,
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomImageView(
                    imagePath: ImageConstant.img_message_feedback,
                    height: 70,
                    width: 70,
                  ),
                  Text(
                    "share_your_experience_btn_lbl".tr(context),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: appTheme.colorFF2C3E50,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                   Text(
                    "faced_issues_yesterday_lbl".tr(context),
                    style: TextStyle(
                      fontSize: 14,
                      color: appTheme.colorFF747688,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: appTheme.colorFF3C0071,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (session.userType.isCustomer){
                          Navigator.of(context).pop();
                          showDialog(
                            context: context,
                            builder: (_) => RateUsPopup(
                              tourId: tourId ?? "",
                              tourName: tourName ?? "",
                            ),
                          );
                        }
                      },
                      child: Text(
                        "give_feedback_btn_lbl".tr(context),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: appTheme.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: appTheme.colorFFF0F0F0,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(8),
                  child: const Icon(Icons.close, size: 20, color: Colors.black54),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}








// class FeedbackFileUploadPopup extends StatefulWidget {
//   const FeedbackFileUploadPopup({Key? key}) : super(key: key);
//
//   @override
//   State<FeedbackFileUploadPopup> createState() => _FeedbackFileUploadPopupState();
// }
//
// class _FeedbackFileUploadPopupState extends State<FeedbackFileUploadPopup> {
//   final TextEditingController feedbackController = TextEditingController();
//   final int maxChars = 160;
//   PlatformFile? selectedFile;
//
//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//       backgroundColor: appTheme.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           return SingleChildScrollView(
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(context).viewInsets.bottom,
//             ),
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Stack(
//                     children: [
//                       Align(
//                         alignment: Alignment.topLeft,
//                         child: Text(
//                           "we_love_your_feedback_lbl".tr(context),
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: appTheme.colorFF2C3E50,
//                           ),
//                         ),
//                       ),
//                       Align(
//                         alignment: Alignment.topRight,
//                         child: GestureDetector(
//                           onTap: () => Navigator.of(context).pop(),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: appTheme.colorFFF0F0F0,
//                               shape: BoxShape.circle,
//                             ),
//                             padding: const EdgeInsets.all(8),
//                             child: const Icon(Icons.close, size: 20, color: Colors.black54),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 16),
//                   _buildFeedbackField(),
//                   const SizedBox(height: 8),
//                   Text(
//                     "optional_lbl".tr(context),
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: appTheme.colorFF9E9E9E,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   _buildFileUploadSection(),
//                   const SizedBox(height: 20),
//                   _buildSubmitButton(),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildFeedbackField() {
//     return TextField(
//       controller: feedbackController,
//       maxLines: 3,
//       maxLength: maxChars,
//       onChanged: (_) => setState(() {}),
//       decoration: InputDecoration(
//         hintText: "app_feedback_description_lbl".tr(context),
//         hintStyle: TextStyle(color: appTheme.colorFF9E9E9E,fontSize: 14),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFFD0D0D0),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFF9E9E9E),
//         ),
//         counterText: '${feedbackController.text.length}/$maxChars',
//         counterStyle: TextStyle(
//           fontSize: 12,
//           color: appTheme.colorFF9E9E9E,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildFileUploadSection() {
//     return GestureDetector(
//       onTap: () async {
//         FilePickerResult? result = await FilePicker.platform.pickFiles(
//           type: FileType.custom,
//           allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
//         );
//         if (result != null && result.files.single.size <= 10 * 1024 * 1024) {
//           setState(() {
//             selectedFile = result.files.single;
//           });
//         } else if (result != null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("file_exceeds_limit_lbl".tr(context))),
//           );
//         }
//       },
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 24),
//         decoration: BoxDecoration(
//           border: Border.all(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.cloud_upload_outlined, color: appTheme.colorFFB592D1, size: 32),
//             const SizedBox(height: 8),
//             Text(
//               selectedFile != null ? selectedFile!.name : "tap_to_upload_lbl".tr(context),
//               style: TextStyle(
//                 color: appTheme.colorFF6B6B6B,
//                 fontSize: 14,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               "max_file_size_lbl".tr(context),
//               style: TextStyle(
//                 fontSize: 12,
//                 color: appTheme.colorFF9E9E9E,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSubmitButton() {
//     bool isButtonEnabled = feedbackController.text.trim().isNotEmpty;
//
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           backgroundColor: isButtonEnabled ? appTheme.colorFF3B0E79 : appTheme.colorFFB592D1,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//         onPressed: () {
//           if (isButtonEnabled){
//             Navigator.of(context).pop();
//           }
//         },
//         child: Text(
//           "submit_feedback_btn_lbl".tr(context),
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w500,
//             color: appTheme.white,
//           ),
//         ),
//       ),
//     );
//   }
//
// }


// class RateUsPopup extends StatefulWidget {
//   const RateUsPopup({Key? key}) : super(key: key);
//
//   @override
//   State<RateUsPopup> createState() => _RateUsPopupState();
// }
//
// class _RateUsPopupState extends State<RateUsPopup> {
//   int selectedRating = 0;
//   final TextEditingController feedbackController = TextEditingController();
//   final int maxChars = 160;
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final double dialogWidth = screenWidth > 420 ? 400 : screenWidth * 0.9;
//
//     return Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//       backgroundColor: appTheme.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(maxWidth: dialogWidth),
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             return SingleChildScrollView(
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).viewInsets.bottom,
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Stack(
//                       children: [
//                         Align(
//                           alignment: Alignment.topLeft,
//                           child: Text(
//                             "rate_us_lbl".tr(context),
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: appTheme.colorFF2C3E50,
//                             ),
//                           ),
//                         ),
//                         Align(
//                           alignment: Alignment.topRight,
//                           child: GestureDetector(
//                             onTap: () => Navigator.of(context).pop(),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color:appTheme.colorFFE5E7EB,
//                                 shape: BoxShape.circle,
//                               ),
//                               padding: const EdgeInsets.all(8),
//                               child: const Icon(Icons.close, size: 20, color: Colors.black54),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 16),
//                     Text.rich(
//                       TextSpan(
//                         text: "how_was_your_lbl".tr(context),
//                         style: TextStyle(fontSize: 16, color: appTheme.colorFF747688),
//                         children: [
//                           TextSpan(
//                             text: 'Dubai City Tour ',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: appTheme.colorFF2C3E50,
//                             ),
//                           ),
//                           TextSpan(text: 'yesterday?'),
//                         ],
//                       ),
//                       textAlign: TextAlign.left,
//                     ),
//                     const SizedBox(height: 20),
//                     _buildStarRating(),
//                     const SizedBox(height: 20),
//                     _buildFeedbackField(),
//                     const SizedBox(height: 8),
//                     Text(
//                       "optional_lbl".tr(context),
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: appTheme.colorFF9E9E9E,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     _buildSubmitButton(),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildStarRating() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(5, (index) {
//         int starIndex = index + 1;
//         return IconButton(
//           icon: Icon(
//             Icons.star,
//             color: starIndex <= selectedRating ? appTheme.colorFFFCB900 : appTheme.colorFF90A4AE,
//             size: 32,
//           ),
//           onPressed: () {
//             setState(() {
//               selectedRating = starIndex;
//             });
//           },
//         );
//       }),
//     );
//   }
//
//   Widget _buildFeedbackField() {
//     return TextField(
//       controller: feedbackController,
//       maxLines: 3,
//       maxLength: maxChars,
//       onChanged: (_) {
//         setState(() {});
//       },
//       decoration: InputDecoration(
//         hintText: "additional_feedback_placeholder_lbl".tr(context),
//         hintStyle: TextStyle(color: appTheme.colorFF90A4AE, fontSize: 14),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFFD0D0D0),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFF9E9E9E),
//         ),
//         counterText: '${feedbackController.text.length}/$maxChars',
//         counterStyle: TextStyle(
//           fontSize: 12,
//           color: appTheme.colorFF9E9E9E,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSubmitButton() {
//     bool isButtonEnabled = selectedRating != 0;
//
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           backgroundColor: isButtonEnabled ? appTheme.colorFF3B0E79 : appTheme.colorFFB592D1,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//         onPressed: () {
//           if (isButtonEnabled){
//             print('Rating: $selectedRating');
//             print('Feedback: ${feedbackController.text}');
//             Navigator.of(context).pop();
//           }
//         },
//         child: Text(
//           "submit_rating_btn_lbl".tr(context),
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w500,
//             color: appTheme.white,
//           ),
//         ),
//       ),
//     );
//   }
// }
