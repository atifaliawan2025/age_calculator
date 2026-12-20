import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../../app/theme/app_colors.dart';
import '../../shared/utils/date_formatters.dart';
import '../../shared/widgets/app_logo.dart';
import '../../shared/widgets/feature_card.dart';
import '../../shared/widgets/gradient_button.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const AppLogo(size: 48),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'welcome'.tr,
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                              Text(
                                'welcome_subtitle'.tr,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: AppColors.cardGradient,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'date_of_birth'.tr,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: controller.nameController,
                            textInputAction: TextInputAction.done,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'your_name'.tr,
                              hintStyle: const TextStyle(color: Colors.white70),
                              fillColor: Colors.white.withValues(alpha: 0.18),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Obx(() {
                            final date = controller.selectedDate.value;
                            return ListTile(
                              onTap: controller.pickDate,
                              tileColor: Colors.white.withValues(alpha: 0.16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              leading: const Icon(
                                Icons.calendar_month,
                                color: Colors.white,
                              ),
                              title: Text(
                                date == null
                                    ? 'select_date'.tr
                                    : DateFormatters.longDate(date),
                                style: const TextStyle(color: Colors.white),
                              ),
                              trailing: const Icon(
                                Icons.edit_calendar,
                                color: Colors.white,
                              ),
                            );
                          }),
                          const SizedBox(height: 16),
                          GradientButton(
                            label: 'calculate_age'.tr,
                            icon: Icons.auto_awesome,
                            onPressed: controller.calculate,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    FeatureCard(
                      title: 'birthday_countdown'.tr,
                      subtitle: 'next_birthday'.tr,
                      icon: Icons.cake_outlined,
                      onTap: controller.openBirthday,
                    ),
                    const SizedBox(height: 12),
                    FeatureCard(
                      title: 'saved_profiles'.tr,
                      subtitle: 'add_profile'.tr,
                      icon: Icons.people_alt_outlined,
                      onTap: () => Get.toNamed(AppRoutes.profiles),
                    ),
                    const SizedBox(height: 12),
                    FeatureCard(
                      title: 'settings'.tr,
                      subtitle: 'appearance'.tr,
                      icon: Icons.settings_outlined,
                      onTap: () => Get.toNamed(AppRoutes.settings),
                    ),
                    const SizedBox(height: 12),
                    FeatureCard(
                      title: 'about'.tr,
                      subtitle: 'app_version'.tr,
                      icon: Icons.info_outline,
                      onTap: () => Get.toNamed(AppRoutes.about),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
