import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sufalamtech_s_application_2/src/itinerary/itinerary_timeline/model/trip_details_model.dart';
import 'package:url_launcher/url_launcher.dart';

class OtherPlatformService {
  /// Shares a local document (PDF/Image) via system share sheet.

  static Future<void> shareDocument({
    required BuildContext context,
    required String fileName,
    String? subject,
    String? text,
  }) async {
    try {
      File? file = await _getDownloadedFile(fileName);

      if (file != null && await file.exists()) {
        await Share.shareXFiles(
          [XFile(file.path)],
          subject: subject ?? 'Sharing Document',
          text: text ?? '',
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('File not found to share.')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to share file: $e')),
      );
    }
  }

  /// Gets the downloaded file from Downloads directory
  static Future<File?> _getDownloadedFile(String fileName) async {
    Directory? dir;

    if (Platform.isAndroid) {
      dir = Directory('/storage/emulated/0/Download');
    } else if (Platform.isIOS) {
      dir = await getApplicationDocumentsDirectory();
    }

    if (dir == null) return null;

    return File('${dir.path}/$fileName');
  }

  static Future<void> sendWhatsAppMessage({
    required BuildContext context,
    required String phone,
    String? message,
  }) async {
    try {
      final String defaultMessage = "Hello! I would like to know more about your services.";
      final String finalMessage = message ?? defaultMessage;

      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=$phone&text=${Uri.encodeComponent(finalMessage)}",);

      final Uri whatsappWebUri = Uri.parse("https://wa.me/${phone.replaceAll('+', '')}?text=${Uri.encodeComponent(finalMessage)}",);

      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      } else if (await canLaunchUrl(whatsappWebUri)) {
        await launchUrl(whatsappWebUri, mode: LaunchMode.externalApplication);
      } else {
        await openWhatsAppStore(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to open WhatsApp: $e')),);
    }
  }

  static Future<void> sendMessage({
    required BuildContext context,
    required String phone,
    required String message,
  }) async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=$phone&text=${Uri.encodeComponent(message)}",);

      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
        return;
      }

      await openWhatsAppStore(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed: $e')),);
    }
  }

  /// Opens WhatsApp download page on Play Store / App Store
  static Future<void> openWhatsAppStore(BuildContext context) async {
    final String storeUrl = Platform.isAndroid
        ? "https://play.google.com/store/apps/details?id=com.whatsapp"
        : "https://apps.apple.com/app/whatsapp-messenger/id310633997";

    final Uri storeUri = Uri.parse(storeUrl);

    if (await canLaunchUrl(storeUri)) {
      await launchUrl(storeUri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open store to install WhatsApp')),
      );
    }
  }

}

class MsgFormatAndSendService {

  static Future<void> sharePackageToursForAgent({required PackageData package,}) async {
    final msg = generatePackageShareMessageForAgent(package);
    await Share.share(msg, subject: "Package Details: ${package.name}",);
  }

  static Future<void> sharePackageToursForCustomer({required PackageData package,}) async {
    final msg = generatePackageShareMessageForCustomer(package);
    await Share.share(msg, subject: "Package Details: ${package.name}",);
  }

  static Future<void> shareTourMessageCustomer({required TourItem tour,}) async {
    final msg = generateTourShareMessageCustomer(tour);
    await Share.share(msg, subject: "Tour Details: ${tour.tour?.name ?? ""}",);
  }

  static Future<void> shareTourMessageAgent({required TourItem tour,}) async {
    final msg = generateTourShareMessageAgent(tour);
    await Share.share(msg, subject: "Tour Assignment: ${tour.tour?.name ?? ""}",);
  }



  static String generateTourShareMessageCustomer(TourItem? tour) {
    if (tour == null) return "No tour data available.";

    final buffer = StringBuffer();

    buffer.writeln("📌 Tour Details 📌");
    buffer.writeln("Tour: ${tour.tour?.name ?? "-"}");
    buffer.writeln("Event: ${tour.event}");
    buffer.writeln("Date: ${tour.tourDate != null ? tour.tourDate!.toLocal().toString().split(' ')[0] : "-"}");
    buffer.writeln("Pick-up: ${tour.pickUpLocation?.name ?? tour.pickUpFrom?.name ?? "-"} at ${tour.pickUpTime}");
    buffer.writeln("Drop-off: ${tour.dropOffLocation?.name ?? tour.dropOffTo?.name ?? "-"}");
    buffer.writeln("");

    buffer.writeln("🚗 Driver Info");
    buffer.writeln("Name: ${tour.driverName}");
    buffer.writeln("Phone: ${tour.driverPhone}");
    buffer.writeln("");

    if (tour.suppliers.isNotEmpty) {
      buffer.writeln("✅ Suppliers / Confirmation Numbers");
      for (var s in tour.suppliers) {
        buffer.writeln("- ${s.name} (${s.phone}) → ${s.confirmationNumber}");
      }
      buffer.writeln("");
    }

    if (tour.media.isNotEmpty) {
      buffer.writeln("📄 Documents / Media");
      for (var m in tour.media) {
        buffer.writeln("- ${m.name}: ${m.fileUrl}");
      }
      buffer.writeln("");
    }

    buffer.writeln("💡 Notes");
    if (tour.remark.isNotEmpty) {
      buffer.writeln(tour.remark);
    } else {
      buffer.writeln("No remarks.");
    }

    return buffer.toString();
  }

  static String generateTourShareMessageAgent(TourItem? tour) {
    if (tour == null) return "No tour data available.";

    final buffer = StringBuffer();

    buffer.writeln("📌 Tour Assignment 📌");
    buffer.writeln("Customer: ${tour.customerDetail?.name ?? "-"}");
    buffer.writeln("Phone: ${tour.customerPhone}");
    buffer.writeln("");

    // Supplier reference numbers
    if (tour.suppliers.isNotEmpty) {
      buffer.writeln("✅ Reference Numbers");
      for (var s in tour.suppliers) {
        buffer.writeln("- ${s.name}: ${s.confirmationNumber} (${s.phone})");
      }
      buffer.writeln("");
    }

    // Pickup / Drop locations
    buffer.writeln("🚩 Locations");
    buffer.writeln("Pick-up: ${tour.pickUpLocation?.name ?? tour.pickUpFrom?.name ?? "-"}");
    buffer.writeln("Drop-off: ${tour.dropOffLocation?.name ?? tour.dropOffTo?.name ?? "-"}");
    buffer.writeln("");

    if (tour.media.isNotEmpty) {
      buffer.writeln("📄 Documents / Media");
      for (var m in tour.media) {
        buffer.writeln("- ${m.name}: ${m.fileUrl}");
      }
      buffer.writeln("");
    }

    // SOCs / Remarks
    buffer.writeln("💡 SOCs / Remarks");
    if (tour.remark.isNotEmpty) {
      buffer.writeln(tour.remark);
    } else {
      buffer.writeln("No special notes.");
    }

    return buffer.toString();
  }

  static String generatePackageShareMessageForCustomer(PackageData? package) {
    if (package == null) return "No package data available.";

    final buffer = StringBuffer();

    buffer.writeln("📦 Package: ${package.name}");
    buffer.writeln(
        "🗓 Dates: ${package.startDate != null ? package.startDate!.toLocal().toString().split(' ')[0] : "-"}"
            " - ${package.endDate != null ? package.endDate!.toLocal().toString().split(' ')[0] : "-"}");

    if (package.referenceNo != null && package.referenceNo!.isNotEmpty) {
      buffer.writeln("🔖 Ref No: ${package.referenceNo}");
    }

    buffer.writeln("");
    buffer.writeln("");

    // Add total tours info
    buffer.writeln("Total Tours: ${package.tour.length}");
    buffer.writeln("");

    for (int i = 0; i < package.tour.length; i++) {
      var tour = package.tour[i];
      buffer.writeln("🎫 Tour ${i + 1} : ${tour.tour?.name ?? "-"}");
      buffer.writeln("📅 Date: ${tour.tourDate != null ? tour.tourDate!.toLocal().toString().split(' ')[0] : "-"}");

      // Format pick-up time as HH:mm
      String formattedTime = "-";
      if (tour.pickUpTime.isNotEmpty) {
        try {
          final parts = tour.pickUpTime.split(":");
          formattedTime = "${parts[0].padLeft(2, '0')}:${parts[1].padLeft(2, '0')}";
        } catch (_) {}
      }

      buffer.writeln("⏰ Time: $formattedTime");
      buffer.writeln("📍 Pick-up: ${tour.pickUpLocation?.name ?? tour.pickUpFrom?.name ?? "-"}");

      buffer.writeln("");
    }

    return buffer.toString();
  }

  static String generatePackageShareMessageForAgent(PackageData? package) {
    if (package == null) return "No package data available.";

    final buffer = StringBuffer();

    // Customer info
    if (package.customer != null) {
      buffer.writeln("👤 Customer: ${package.customer!.name}");
      buffer.writeln("📞 Phone: ${package.customerPhone}");
    }

    // Reference number
    if (package.referenceNo != null && package.referenceNo!.isNotEmpty) {
      buffer.writeln("🔖 Ref No: ${package.referenceNo}");
    }

    buffer.writeln("");

    // Package info
    buffer.writeln("📦 Package: ${package.name}");
    buffer.writeln(
        "🗓 Dates: ${package.startDate != null ? package.startDate!.toLocal().toString().split(' ')[0] : "-"}"
            " - ${package.endDate != null ? package.endDate!.toLocal().toString().split(' ')[0] : "-"}");

    buffer.writeln("");
    buffer.writeln("Total Tours: ${package.tour.length}");
    buffer.writeln("");

    // Tours
    for (int i = 0; i < package.tour.length; i++) {
      var tour = package.tour[i];
      buffer.writeln("🎫 Tour ${i + 1}: ${tour.tour?.name ?? "-"}");
      buffer.writeln("📅 Date: ${tour.tourDate != null ? tour.tourDate!.toLocal().toString().split(' ')[0] : "-"}");

      // Format pick-up time as HH:mm
      String formattedTime = "-";
      if (tour.pickUpTime.isNotEmpty) {
        try {
          final parts = tour.pickUpTime.split(":");
          formattedTime = "${parts[0].padLeft(2, '0')}:${parts[1].padLeft(2, '0')}";
        } catch (_) {}
      }

      buffer.writeln("⏰ Time: $formattedTime");
      buffer.writeln("📍 Pick-up: ${tour.pickUpLocation?.name ?? tour.pickUpFrom?.name ?? "-"}");

      buffer.writeln("");
    }

    return buffer.toString();
  }


}