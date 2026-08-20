import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/services/notification_service.dart';
import '../../providers/admin_provider.dart';
import '../../models/category_model.dart';

class ManageCategoriesScreen extends StatefulWidget {
  const ManageCategoriesScreen({super.key});

  @override
  State<ManageCategoriesScreen> createState() => _ManageCategoriesScreenState();
}

class _ManageCategoriesScreenState extends State<ManageCategoriesScreen> {
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _saveCategory() async {
    if (_titleController.text.trim().isEmpty) return;

    final category = CategoryModel(
      id: 'cat_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      iconName: 'book',
      imageUrl: 'https://images.unsplash.com/photo-1509228468518-180dd4864904',
    );

    final adminProvider = context.read<AdminProvider>();
    final success = await adminProvider.addCategory(category);

    if (!mounted) return;
    if (success) {
      NotificationService.showMessage(context, "Yangi fan/kategoriya qo'shildi!");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Kategoriya Qo\'shish')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: _titleController,
              label: 'Fan Nomi',
              hint: 'Masalan: Biologiya',
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Fanni Saqlash',
              isLoading: adminProvider.isLoading,
              onPressed: _saveCategory,
            ),
          ],
        ),
      ),
    );
  }
}
