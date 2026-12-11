import 'package:garaji_core/garaji_core.dart';
import 'package:url_launcher/url_launcher.dart';

class PhoneActions {
  const PhoneActions._();

  static Uri tel(String phone) =>
      Uri.parse('tel:${PhoneFormat.normalizeIraq(phone)}');

  static Uri whatsapp(String phone) =>
      Uri.parse('https://wa.me/${PhoneFormat.toInternational(phone)}');

  static Future<bool> call(String phone) => _open(tel(phone));

  static Future<bool> chat(String phone) => _open(whatsapp(phone));

  static Future<bool> _open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
