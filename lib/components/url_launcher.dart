import 'package:url_launcher/url_launcher.dart';

class UrlLauncher {
  static Future<void> launchWhatsapp({
    required String phone,
    String? message,
  }) async {
    await launchUrl(Uri(
      scheme: 'whatsapp',
      host: 'send',
      queryParameters: {
        'phone': phone,
        'text': message,
      },
    ));
  }
}
