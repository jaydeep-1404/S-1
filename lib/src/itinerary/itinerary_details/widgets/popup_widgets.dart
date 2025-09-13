
import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/localization/app_localization.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_details/provider/feedback_provider.dart';
import '../../../../core/app_export.dart';
import '../../../../core/enums/common_enums.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../support/raise_concern/widgets/bottomsheet.dart';
import '../provider/rating_provider.dart';

/// RATE US INPUT POPUP

class RateUsPopup extends StatelessWidget {
  final String tourId;
  final String tourName;

  const RateUsPopup({Key? key, required this.tourId, required this.tourName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final double dialogWidth = screenWidth > 420 ? 400 : screenWidth * 0.9;
    final provider = context.watch<RatingProvider>();
    final rateMsgCtrl = TextEditingController(text: provider.description)
      ..selection = TextSelection.fromPosition(
        TextPosition(offset: provider.description.length),
      );

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: appTheme.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: dialogWidth),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, provider),
                    const SizedBox(height: 10),
                    _buildTourText(context, tourName),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildOptionContainer(context, FeedbackOption.bad),
                        buildOptionContainer(context, FeedbackOption.veryGood),
                        buildOptionContainer(context, FeedbackOption.good),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _buildFeedbackField(context, provider, rateMsgCtrl),
                    const SizedBox(height: 8),
                    _buildOptionalText(context),
                    const SizedBox(height: 8),
                    _buildAttachLabel(context),
                    const SizedBox(height: 8),
                    _buildFileUploadSection(context, provider),
                    const SizedBox(height: 15),
                    _buildSubmitButton(context, provider),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, RatingProvider provider) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text("rate_us_lbl".tr(context),
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: appTheme.colorFF2C3E50)),
      GestureDetector(
        onTap: () {
          NavigatorService.goBack();
          provider.clearData();
        },
        child: Container(
          decoration: BoxDecoration(color: appTheme.colorFFE5E7EB, shape: BoxShape.circle),
          padding: const EdgeInsets.all(5),
          child: const Icon(Icons.close, size: 20, color: Colors.black54),
        ),
      ),
    ],
  );

  Widget _buildTourText(BuildContext context, tourName) => Text.rich(
    TextSpan(
      text: "how_was_your_lbl".tr(context),
      style: TextStyle(fontSize: 16, color: appTheme.colorFF747688),
      children: [
        TextSpan(
          text: "${tourName ?? ''}?",
          style: TextStyle(fontWeight: FontWeight.bold, color: appTheme.colorFF2C3E50),
        ),
        // const TextSpan(text: 'yesterday?'),
      ],
    ),
  );

  Widget buildOptionContainer(BuildContext context, FeedbackOption option) {
    final provider = context.watch<RatingProvider>();
    final isSelected = provider.selectedOption == option;

    return Expanded(
      child: GestureDetector(
        onTap: () => context.read<RatingProvider>().setOption(option),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              margin: EdgeInsets.symmetric(horizontal: 8),
              width: 120,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.grey[300],
                border: Border.all(
                  color: isSelected ? appTheme.colorFF3C0E79 : Colors.transparent,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomImageView(
                    imagePath: _getImageForOption(option),
                    height: 35,
                    width: 35,
                  ),
                  SizedBox(height: 8),
                  Text(
                    _getLabelForOption(option),
                    style: TextStyle(
                        color: isSelected ? Colors.black : Colors.grey[700],
                        fontWeight: FontWeight.w500,
                        fontSize: 12
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Positioned(
                top: -10,
                right: 0,
                child: Container(
                  height: 24,
                  width: 24,
                  decoration: BoxDecoration(
                    color: appTheme.colorFF3C0E79,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackField(BuildContext context, RatingProvider provider, TextEditingController controller) {
    return TextField(
      controller: controller,
      maxLines: 3,
      maxLength: 160,
      onChanged: (val) => provider.setDescription(val),
      decoration: InputDecoration(
        hintText: "additional_feedback_placeholder_lbl".tr(context),
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        hintStyle: TextStyle(color: appTheme.colorFF90A4AE, fontSize: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: appTheme.colorFFD0D0D0),
        ),
        counterText: '${provider.description.length}/160',
        counterStyle: TextStyle(fontSize: 10, color: appTheme.colorFF9E9E9E),
      ),
    );
  }

  Widget _buildOptionalText(BuildContext context) => Text(
    "optional_lbl".tr(context),
    style: TextStyle(fontSize: 12, color: appTheme.colorFF9E9E9E),
  );

  Widget _buildAttachLabel(BuildContext context) => Align(
    alignment: Alignment.topLeft,
    child: Text("attach_file_lbl".tr(context),
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: appTheme.colorFF2C3E50)),
  );

    Widget _buildFileUploadSection(BuildContext context, RatingProvider provider) {
    return GestureDetector(
      onTap: () async {
        FocusScope.of(context).unfocus();
        AttachmentBottomSheet.show(
          context,
          onCameraTap: () async {
            await provider.pickFromCamera();
          },
          onFileTap: () async {
            await provider.pickFromFile();
          },
        );
        // FilePickerResult? result = await FilePicker.platform.pickFiles(
        //   type: FileType.custom,
        //   allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
        // );
        // if (result != null && result.files.single.size <= 10 * 1024 * 1024) {
        //   provider.setFile(result.files.single);
        // } else if (result != null) {
        //   ScaffoldMessenger.of(context).showSnackBar(
        //     SnackBar(content: Text("file_exceeds_limit_lbl".tr(context))),
        //   );
        // }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_upload_outlined, color: appTheme.colorFFB592D1, size: 25),
            const SizedBox(height: 6),
            // Text(
            //   provider.selectedFile != null ? provider.selectedFile!.name : "tap_to_upload_lbl".tr(context),
            //   style: TextStyle(color: appTheme.colorFF6B6B6B, fontSize: 12),
            // ),
            Text(
              "max_file_size_lbl".tr(context),
              style: TextStyle(
                fontSize: 10,
                color: appTheme.colorFF9E9E9E,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, RatingProvider provider) {
    final isButtonEnabled = provider.description.trim().isNotEmpty && !provider.isLoading;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10),
          backgroundColor: isButtonEnabled ? appTheme.colorFF3B0E79 : appTheme.colorFFB592D1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: isButtonEnabled ? () => provider.submitRating(tourId) : null,
        child: provider.isLoading
            ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : Text("submit_rating_btn_lbl".tr(context),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: appTheme.white)),
      ),
    );
  }

  String _getImageForOption(FeedbackOption option) {
    switch (option) {
      case FeedbackOption.bad:
        return ImageConstant.img_emoji_bad;
      case FeedbackOption.good:
        return ImageConstant.img_emoji_good;
      case FeedbackOption.veryGood:
        return ImageConstant.img_emoji_very_good;
    }
  }

  String _getLabelForOption(FeedbackOption option) {
    switch (option) {
      case FeedbackOption.bad:
        return 'Bad';
      case FeedbackOption.good:
        return 'Good';
      case FeedbackOption.veryGood:
        return 'Very Good';
    }
  }
}


// class RateUsPopup extends StatelessWidget {
//   final String tourId;
//
//   const RateUsPopup({Key? key, required this.tourId}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final double dialogWidth = screenWidth > 420 ? 400 : screenWidth * 0.9;
//
//     return Dialog(
//       insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//       backgroundColor: appTheme.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       child: ConstrainedBox(
//         constraints: BoxConstraints(maxWidth: dialogWidth),
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
//           child: Consumer<RatingProvider>(
//             builder: (context, provider, _) {
//               return SingleChildScrollView(
//                 padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildHeader(context),
//                     const SizedBox(height: 16),
//                     _buildSubtitle(context),
//                     const SizedBox(height: 20),
//                     _buildStarRating(provider),
//                     const SizedBox(height: 20),
//                     _buildFeedbackField(provider, context),
//                     const SizedBox(height: 8),
//                     _buildOptionalLabel(context),
//                     const SizedBox(height: 20),
//                     _buildSubmitButton(provider, context),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader(BuildContext context) {
//     return Stack(
//       children: [
//         Align(
//           alignment: Alignment.topLeft,
//           child: Text(
//             "rate_us_lbl".tr(context),
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: appTheme.colorFF2C3E50,
//             ),
//           ),
//         ),
//         Align(
//           alignment: Alignment.topRight,
//           child: GestureDetector(
//             onTap: () => Navigator.of(context).pop(),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: appTheme.colorFFE5E7EB,
//                 shape: BoxShape.circle,
//               ),
//               padding: const EdgeInsets.all(8),
//               child: const Icon(Icons.close, size: 20, color: Colors.black54),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildSubtitle(BuildContext context) {
//     return Text.rich(
//       TextSpan(
//         text: "how_was_your_lbl".tr(context),
//         style: TextStyle(fontSize: 16, color: appTheme.colorFF747688),
//         children: [
//           TextSpan(
//             text: 'Dubai City Tour ',
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: appTheme.colorFF2C3E50,
//             ),
//           ),
//           const TextSpan(text: 'yesterday?'),
//         ],
//       ),
//       textAlign: TextAlign.left,
//     );
//   }
//
//   Widget _buildStarRating(RatingProvider provider) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(5, (index) {
//         int starIndex = index + 1;
//         return IconButton(
//           icon: Icon(
//             Icons.star,
//             color: starIndex <= provider.selectedRating ? appTheme.colorFFFCB900 : appTheme.colorFF90A4AE,
//             size: 32,
//           ),
//           onPressed: () => provider.setRating(starIndex),
//         );
//       }),
//     );
//   }
//
//   Widget _buildFeedbackField(RatingProvider provider, context) {
//     return TextField(
//       controller: TextEditingController(text: provider.description),
//       maxLines: 3,
//       maxLength: 160,
//       onChanged: provider.setDescription,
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
//         counterText: '${provider.description.length}/160',
//         counterStyle: TextStyle(fontSize: 12, color: appTheme.colorFF9E9E9E),
//       ),
//     );
//   }
//
//   Widget _buildOptionalLabel(BuildContext context) {
//     return Text(
//       "optional_lbl".tr(context),
//       style: TextStyle(fontSize: 12, color: appTheme.colorFF9E9E9E),
//     );
//   }
//
//   Widget _buildSubmitButton(RatingProvider provider, BuildContext context) {
//     final bool enabled = provider.selectedRating != 0 && !provider.isLoading;
//
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           backgroundColor: enabled ? appTheme.colorFF3B0E79 : appTheme.colorFFB592D1,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//         onPressed: enabled ? () async {
//           await provider.submitRating(tourId);
//         } : null,
//         child: provider.isLoading ? SizedBox(
//           height: 20,
//           width: 20,
//           child: CircularProgressIndicator(
//             color: appTheme.white,
//             strokeWidth: 2,
//           ),
//         ) :
//         Text(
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



/// FEEDBACK INPUT POPUP

class FeedbackFileUploadPopup extends StatelessWidget {
  final String tourId;

  final int maxChars = 160;

  const FeedbackFileUploadPopup({Key? key, required this.tourId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: appTheme.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 20),
              child: Consumer<FeedbackProvider>(
                builder: (context, provider, _) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context),
                      const SizedBox(height: 16),
                      _buildFeedbackField(provider, context),
                      const SizedBox(height: 20),
                      _buildSubmitButton(provider, context),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "we_love_your_feedback_lbl".tr(context),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: appTheme.colorFF2C3E50,
            ),
          ),
        ),
        Align(
          alignment: Alignment.topRight,
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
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
    );
  }

  Widget _buildFeedbackField(FeedbackProvider provider, context) {
    return TextField(
      controller: TextEditingController(text: provider.description),
      maxLines: 3,
      maxLength: maxChars,
      onChanged: provider.setDescription,
      decoration: InputDecoration(
        hintText: "app_feedback_description_lbl".tr(context),
        hintStyle: TextStyle(color: appTheme.colorFF9E9E9E, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: appTheme.colorFFD0D0D0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: appTheme.colorFF9E9E9E),
        ),
        counterText: '${provider.description.length}/$maxChars',
        counterStyle: TextStyle(
          fontSize: 12,
          color: appTheme.colorFF9E9E9E,
        ),
      ),
    );
  }

  Widget _buildSubmitButton(FeedbackProvider provider, BuildContext context) {
    bool isButtonEnabled = provider.description.trim().isNotEmpty && !provider.isLoading;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10),
          backgroundColor: isButtonEnabled ? appTheme.colorFF3B0E79 : appTheme.colorFFB592D1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: isButtonEnabled
            ? () async {
          await provider.submitFeedback(tourId);
        }
            : null,
        child: provider.isLoading
            ? SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(
            color: appTheme.white,
            strokeWidth: 2,
          ),
        )
            : Text(
          "submit_feedback_btn_lbl".tr(context),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: appTheme.white,
          ),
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
//   final TextEditingController rateMsgCtrl = TextEditingController();
//   final int maxChars = 160;
//   PlatformFile? selectedFile;
//   FeedbackOption selectedOption = FeedbackOption.veryGood;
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
//                 padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
//                               padding: const EdgeInsets.all(5),
//                               child: const Icon(Icons.close, size: 20, color: Colors.black54),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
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
//                     const SizedBox(height: 18),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         buildOptionContainer(FeedbackOption.bad),
//                         buildOptionContainer(FeedbackOption.veryGood),
//                         buildOptionContainer(FeedbackOption.good),
//                       ],
//                     ),
//                     const SizedBox(height: 18),
//                     _buildFeedbackField(),
//                     const SizedBox(height: 8),
//                     Text(
//                       "optional_lbl".tr(context),
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: appTheme.colorFF9E9E9E,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Align(
//                       alignment: Alignment.topLeft,
//                       child: Text(
//                         "attach_file_lbl".tr(context),
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.bold,
//                           color: appTheme.colorFF2C3E50,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     _buildFileUploadSection(),
//                     const SizedBox(height: 15),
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
//   void onSelect(FeedbackOption option) {
//     setState(() {
//       selectedOption = option;
//     });
//   }
//
//   String getImageForOption(FeedbackOption option) {
//     switch (option) {
//       case FeedbackOption.bad:
//         return ImageConstant.img_emoji_bad;
//       case FeedbackOption.good:
//         return ImageConstant.img_emoji_good;
//       case FeedbackOption.veryGood:
//         return ImageConstant.img_emoji_very_good;
//     }
//   }
//
//   String getLabelForOption(FeedbackOption option) {
//     switch (option) {
//       case FeedbackOption.bad:
//         return 'Bad';
//       case FeedbackOption.good:
//         return 'Good';
//       case FeedbackOption.veryGood:
//         return 'Very Good';
//     }
//   }
//
//   Widget buildOptionContainer(FeedbackOption option) {
//     final isSelected = selectedOption == option;
//
//     return Expanded(
//       child: GestureDetector(
//         onTap: () => onSelect(option),
//         child: Stack(
//           clipBehavior: Clip.none,
//           children: [
//             Container(
//               padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
//               margin: EdgeInsets.symmetric(horizontal: 8),
//               width: 120,
//               decoration: BoxDecoration(
//                 color: isSelected ? Colors.white : Colors.grey[300],
//                 border: Border.all(
//                   color: isSelected ? appTheme.colorFF3C0E79 : Colors.transparent,
//                   width: 1,
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   CustomImageView(
//                     imagePath: getImageForOption(option),
//                     height: 35,
//                     width: 35,
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     getLabelForOption(option),
//                     style: TextStyle(
//                         color: isSelected ? Colors.black : Colors.grey[700],
//                         fontWeight: FontWeight.w500,
//                         fontSize: 12
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (isSelected)
//               Positioned(
//                 top: -10,
//                 right: 0,
//                 child: Container(
//                   height: 24,
//                   width: 24,
//                   decoration: BoxDecoration(
//                     color: appTheme.colorFF3C0E79,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: Colors.white, width: 2),
//                   ),
//                   child: Icon(
//                     Icons.check,
//                     color: Colors.white,
//                     size: 16,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildFeedbackField() {
//     return TextField(
//       controller: rateMsgCtrl,
//       maxLines: 3,
//       maxLength: maxChars,
//       onChanged: (_) {},
//       decoration: InputDecoration(
//         hintText: "additional_feedback_placeholder_lbl".tr(context),
//         contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//         hintStyle: TextStyle(color: appTheme.colorFF90A4AE, fontSize: 13),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
//         ),
//         disabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
//         ),
//         counterText: '${rateMsgCtrl.text.length}/$maxChars',
//         counterStyle: TextStyle(
//           fontSize: 10,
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
//         padding: const EdgeInsets.symmetric(vertical: 10),
//         decoration: BoxDecoration(
//           border: Border.all(color: appTheme.colorFFD0D0D0, style: BorderStyle.solid),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.cloud_upload_outlined, color: appTheme.colorFFB592D1, size: 25),
//             const SizedBox(height: 6),
//             Text(
//               selectedFile != null ? selectedFile!.name : "tap_to_upload_lbl".tr(context),
//               style: TextStyle(
//                 color: appTheme.colorFF6B6B6B,
//                 fontSize: 12,
//               ),
//             ),
//             Text(
//               "max_file_size_lbl".tr(context),
//               style: TextStyle(
//                 fontSize: 10,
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
//     bool isButtonEnabled = rateMsgCtrl.text.trim().isNotEmpty;
//
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 10),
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
