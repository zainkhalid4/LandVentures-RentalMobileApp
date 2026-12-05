import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

void whatsappMessage() async {
  String phoneNumber = '+923345019502';
  String message = 'Hey';
  String url = 'whatsapp://send?phone=$phoneNumber&text=$message';
  await launchUrlString(url);
}
void sendSmsMessage() async {
  try {
    await launch(
      'sms:+923345019602?body=${Uri.encodeComponent('Help Me ')}',
      forceWebView: false,
    );
  } catch (e) {
    print('Error launching SMS app: $e');
  }
}