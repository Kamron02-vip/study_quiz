import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/widgets/custom_button.dart';
import '../../models/video_lesson_model.dart';
import '../../providers/video_provider.dart';

class AddVideoLessonScreen extends StatefulWidget {
  const AddVideoLessonScreen({super.key});

  @override
  State<AddVideoLessonScreen> createState() => _AddVideoLessonScreenState();
}

class _AddVideoLessonScreenState extends State<AddVideoLessonScreen> {
  final _titleController = TextEditingController();
  final _videoUrlController = TextEditingController();
  final _thumbnailUrlController = TextEditingController();
  final _durationController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCategoryId = 'math';
  String _selectedCategoryTitle = 'Matematika';
  bool _isLoading = false;

  final Map<String, String> _categoriesMap = {
    'math': 'Matematika',
    'english': 'Ingliz tili',
    'cs': 'Informatika',
    'physics': 'Fizika',
  };

  @override
  void dispose() {
    _titleController.dispose();
    _videoUrlController.dispose();
    _thumbnailUrlController.dispose();
    _durationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submitVideoLesson() async {
    final title = _titleController.text.trim();
    final videoUrl = _videoUrlController.text.trim();
    final duration = _durationController.text.trim();

    if (title.isEmpty || videoUrl.isEmpty) {
      NotificationService.showMessage(context, "Iltimos, sarlavha va video havolasini kiriting!");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final newVideo = VideoLessonModel(
      id: 'vid_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      categoryId: _selectedCategoryId,
      categoryTitle: _selectedCategoryTitle,
      videoUrl: videoUrl,
      thumbnailUrl: _thumbnailUrlController.text.trim().isNotEmpty
          ? _thumbnailUrlController.text.trim()
          : 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3',
      duration: duration.isNotEmpty ? duration : '12:00',
      description: _descriptionController.text.trim(),
      createdAt: DateTime.now(),
    );

    await context.read<VideoProvider>().addVideoLesson(newVideo);

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
      NotificationService.showMessage(context, "🎥 Yangi video dars muvaffaqiyatli qo'shildi!");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yangi Video Dars Qo\'shish'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Video Dars Nomi',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.video_label),
              ),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: _selectedCategoryId,
              decoration: const InputDecoration(
                labelText: 'Tegishli Fan',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: _categoriesMap.entries.map((entry) {
                return DropdownMenuItem<String>(
                  value: entry.key,
                  child: Text(entry.value),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedCategoryId = val;
                    _selectedCategoryTitle = _categoriesMap[val] ?? 'Fan';
                  });
                }
              },
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _videoUrlController,
              decoration: const InputDecoration(
                labelText: 'Video Havolasi (URL / YouTube)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.link),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _thumbnailUrlController,
              decoration: const InputDecoration(
                labelText: 'Rasm/Thumbnail Havolasi (ixtiyoriy)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.image),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Davomiyligi (masalan: 14:30)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.timer),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Dars haqida qisqacha tavsif',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 24),

            CustomButton(
              text: '🎥 Video Darsni Saqlash',
              isLoading: _isLoading,
              onPressed: () {
                _submitVideoLesson();
              },
            ),
          ],
        ),
      ),
    );
  }
}
