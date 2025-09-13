import 'package:url_launcher/url_launcher.dart';

class ContactService {
  static Future<void> callPhoneNumber(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch dialer for $phone';
    }
  }
}
