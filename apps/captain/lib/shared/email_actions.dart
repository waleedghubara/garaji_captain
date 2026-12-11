import 'package:url_launcher/url_launcher.dart';

class EmailActions {
  const EmailActions._();

  static Uri mailto(String email, {String? subject}) => Uri.parse(
        'mailto:${email.trim()}'
        '${subject == null ? '' : '?subject=${Uri.encodeComponent(subject)}'}',
      );

  static Future<bool> compose(String email, {String? subject}) async {
    try {
      return await launchUrl(
        mailto(email, subject: subject),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      return false;
    }
  }
}
