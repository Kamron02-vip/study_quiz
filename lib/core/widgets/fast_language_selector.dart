import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/config/app_colors.dart';
import '../../features/providers/locale_provider.dart';

class FastLanguageSelector extends StatelessWidget {
  const FastLanguageSelector({super.key});

  static void showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final localeProvider = context.watch<LocaleProvider>();
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '⚡ Tilni Tanlang (Language)',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildTile(context, '🇺🇿', 'O\'zbekcha', 'uz', localeProvider),
              _buildTile(context, '🇷🇺', 'Русский', 'ru', localeProvider),
              _buildTile(context, '🇬🇧', 'English', 'en', localeProvider),
            ],
          ),
        );
      },
    );
  }

  static Widget _buildTile(
    BuildContext context,
    String flag,
    String name,
    String code,
    LocaleProvider provider,
  ) {
    final isSelected = provider.localeCode == code;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary.withValues(alpha: 0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected ? AppColors.primary : Colors.grey.shade300,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Text(flag, style: const TextStyle(fontSize: 24)),
        title: Text(
          name,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? AppColors.primary : null,
          ),
        ),
        trailing: isSelected ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
        onTap: () async {
          await provider.setLocale(code);
          if (context.mounted) Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();
    String flag = '🇺🇿';
    if (localeProvider.localeCode == 'ru') flag = '🇷🇺';
    if (localeProvider.localeCode == 'en') flag = '🇬🇧';

    return InkWell(
      onTap: () => showLanguageBottomSheet(context),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(flag, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 4),
            Text(
              localeProvider.localeCode.toUpperCase(),
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
