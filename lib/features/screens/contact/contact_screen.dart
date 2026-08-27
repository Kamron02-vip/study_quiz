import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/locale_provider.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<LocaleProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(LocalizationHelper.of(context, 'contact'))),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CustomCard(
              child: ListTile(
                leading: const Icon(Icons.email, color: AppColors.primary),
                title: const Text('Email'),
                subtitle: const Text('kamronnm121007@gmail.com'),
              ),
            ),
            const SizedBox(height: 12),
            CustomCard(
              child: const ListTile(
                leading: Icon(Icons.telegram, color: AppColors.primary),
                title: Text('Telegram Admin'),
                subtitle: Text('@study_quiz_admin'),
              ),
            ),
            const SizedBox(height: 12),
            CustomCard(
              child: ListTile(
                leading: const Icon(Icons.phone, color: AppColors.primary),
                title: Text(LocalizationHelper.of(context, 'phone')),
                subtitle: const Text('+998 90 123 45 67'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
