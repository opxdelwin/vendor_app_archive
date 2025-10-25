import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLaunchers {
  static Future<bool> launchMaps(LatLng? latlng) async {
    if (latlng == null) {
      return false;
    }

    final url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${latlng.latitude},${latlng.longitude}');
    return await launchUrl(url);
  }

  static Future<bool> launchTelephone(String number) async {
    final url = Uri.parse('tel://$number');
    return await launchUrl(url);
  }
}
