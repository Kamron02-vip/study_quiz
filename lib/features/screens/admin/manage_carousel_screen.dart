import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/services/notification_service.dart';
import '../../providers/admin_provider.dart';
import '../../models/carousel_model.dart';

class ManageCarouselScreen extends StatefulWidget {
  const ManageCarouselScreen({super.key});

  @override
  State<ManageCarouselScreen> createState() => _ManageCarouselScreenState();
}

class _ManageCarouselScreenState extends State<ManageCarouselScreen> {
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  Future<void> _saveCarousel() async {
    if (_titleController.text.trim().isEmpty) return;

    final carousel = CarouselModel(
      id: 'car_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      subtitle: _subtitleController.text.trim(),
      imageUrl: 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3',
    );

    final adminProvider = context.read<AdminProvider>();
    final success = await adminProvider.addCarousel(carousel);

    if (!mounted) return;
    if (success) {
      NotificationService.showMessage(context, "Yangi karusel slaydi qo'shildi!");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Karusel Qo\'shish')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(
              controller: _titleController,
              label: 'Karusel Sarlavhasi',
              hint: 'Yozgi Imtihonlar Aksiyasi',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _subtitleController,
              label: 'Kichik Izoh (Subtitle)',
              hint: 'Qatnashing va sovg\'alarga ega bo\'ling',
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Karuselni Qo\'shish',
              isLoading: adminProvider.isLoading,
              onPressed: _saveCarousel,
            ),
          ],
        ),
      ),
    );
  }
}
