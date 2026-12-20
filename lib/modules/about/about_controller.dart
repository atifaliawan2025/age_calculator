import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutController extends GetxController {
  final version = ''.obs;

  static const supportEmail = 'support@agecalculator.app';
  static const androidPackage = 'com.atif.calculatedage.age_calculator';
  static const iosAppId = '0000000000';

  @override
  void onInit() {
    super.onInit();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      version.value = '${info.version} (${info.buildNumber})';
    } catch (_) {
      version.value = '1.0.0';
    }
  }

  Future<void> contactSupport() async {
    final uri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      query: 'subject=Age Calculator support',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> rateApp() async {
    final uri = GetPlatform.isIOS
        ? Uri.parse('https://apps.apple.com/app/id$iosAppId')
        : Uri.parse(
            'https://play.google.com/store/apps/details?id=$androidPackage',
          );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> shareApp() async {
    await SharePlus.instance.share(
      ShareParams(
        text:
            'Age Calculator – Date & Birthday. Calculate exact age and birthday countdowns offline.',
      ),
    );
  }
}
