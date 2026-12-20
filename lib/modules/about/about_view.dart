import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../shared/widgets/app_logo.dart';
import 'about_controller.dart';

class AboutView extends GetView<AboutController> {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('about'.tr)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(child: AppLogo(size: 88)),
          const SizedBox(height: 16),
          Text(
            'app_name'.tr,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Obx(
            () => Text(
              '${'app_version'.tr}: ${controller.version.value}',
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.mail_outline),
            title: Text('contact_support'.tr),
            subtitle: const Text(AboutController.supportEmail),
            onTap: controller.contactSupport,
          ),
          ListTile(
            leading: const Icon(Icons.star_outline),
            title: Text('rate_app'.tr),
            onTap: controller.rateApp,
          ),
          ListTile(
            leading: const Icon(Icons.share_outlined),
            title: Text('share_app'.tr),
            onTap: controller.shareApp,
          ),
        ],
      ),
    );
  }
}
