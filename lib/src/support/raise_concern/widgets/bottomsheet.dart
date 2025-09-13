import 'package:flutter/material.dart';
import 'package:sufalamtech_s_application_2/core/app_export.dart';

class AttachmentBottomSheet extends StatelessWidget {
  final Future<void> Function() onCameraTap;
  final Future<void> Function() onFileTap;

  const AttachmentBottomSheet({
    Key? key,
    required this.onCameraTap,
    required this.onFileTap,
  }) : super(key: key);

  /// Show the bottom sheet
  static Future<void> show(
      BuildContext context, {
        required Future<void> Function() onCameraTap,
        required Future<void> Function() onFileTap,
      }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AttachmentBottomSheet(
        onCameraTap: onCameraTap,
        onFileTap: onFileTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: TextButton.icon(
                onPressed: () async {
                  await onCameraTap();
                  if (Navigator.canPop(context)) Navigator.pop(context);
                },
                icon: Icon(Icons.camera_alt, color: Colors.blueAccent.shade700),
                label: Text(
                  "Camera",
                  style: TextStyleHelper.instance.title20Medium.copyWith(
                    color: appTheme.blackCustom,
                    fontSize: 15.fSize,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextButton.icon(
                onPressed: () async {
                  await onFileTap();
                  if (Navigator.canPop(context)) Navigator.pop(context);
                },
                icon: const Icon(Icons.attach_file, color: Colors.green),
                label: Text(
                  "File",
                  style: TextStyleHelper.instance.title20Medium.copyWith(
                    color: appTheme.blackCustom,
                    fontSize: 15.fSize,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  backgroundColor: Colors.green.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
