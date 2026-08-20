import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/theme_provider.dart';
import '../../providers/locale_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final localeProvider = context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sozlamalar'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Dark Mode Switch
            CustomCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SwitchListTile(
                title: const Text(
                  'Tungi rejim (Dark Mode)',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Mavzu ranglarini almashtirish'),
                value: themeProvider.isDark,
                onChanged: (val) {
                  themeProvider.toggleTheme(val);
                },
              ),
            ),
            const SizedBox(height: 16),

            // Language Selector Card
            CustomCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ilova Tili (Language)',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  RadioListTile<String>(
                    title: const Text('🇺🇿 O\'zbekcha'),
                    value: 'uz',
                    groupValue: localeProvider.localeCode,
                    onChanged: (val) {
                      if (val != null) localeProvider.setLocale(val);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('🇷🇺 Русский'),
                    value: 'ru',
                    groupValue: localeProvider.localeCode,
                    onChanged: (val) {
                      if (val != null) localeProvider.setLocale(val);
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('🇬🇧 English'),
                    value: 'en',
                    groupValue: localeProvider.localeCode,
                    onChanged: (val) {
                      if (val != null) localeProvider.setLocale(val);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
