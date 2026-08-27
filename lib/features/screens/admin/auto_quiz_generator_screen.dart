import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../core/services/ai_quiz_generator_service.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../models/quiz_model.dart';
import '../../providers/admin_provider.dart';
import '../../providers/quiz_provider.dart';

class AutoQuizGeneratorScreen extends StatefulWidget {
  const AutoQuizGeneratorScreen({super.key});

  @override
  State<AutoQuizGeneratorScreen> createState() => _AutoQuizGeneratorScreenState();
}

class _AutoQuizGeneratorScreenState extends State<AutoQuizGeneratorScreen> {
  final _topicController = TextEditingController();
  QuizModel? _generatedQuiz;
  bool _isGenerating = false;

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  void _generateQuiz() {
    final topic = _topicController.text.trim();
    if (topic.isEmpty) {
      NotificationService.showMessage(context, "Mavzu nomini kiriting", isError: true);
      return;
    }

    setState(() {
      _isGenerating = true;
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      final quiz = AiQuizGeneratorService.generateQuiz(
        topic: topic,
        categoryId: 'math',
      );
      if (mounted) {
        setState(() {
          _generatedQuiz = quiz;
          _isGenerating = false;
        });
        NotificationService.showMessage(context, "⚡ Auto-Test muvaffaqiyatli yaratildi!");
      }
    });
  }

  Future<void> _saveAndStartQuiz() async {
    if (_generatedQuiz == null) return;

    final adminProvider = context.read<AdminProvider>();
    await adminProvider.addQuiz(_generatedQuiz!);

    if (!mounted) return;
    context.read<QuizProvider>().startQuiz(_generatedQuiz!);
    Navigator.pop(context);
    Navigator.pushNamed(context, '/quiz');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⚡ Avto Test Yaratgich (AI)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.white, size: 36),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tezkor Avto-Test Generator',
                          style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Mavzu nomini yozing, generator avtomatik 5 ta savol va javoblarni tayyorlab beradi.',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            CustomTextField(
              controller: _topicController,
              label: 'Mavzu yoki Fan Nomi',
              hint: 'Masalan: Matematika, English B2, Fizika, Informatika',
            ),
            const SizedBox(height: 16),

            CustomButton(
              text: '⚡ Avto Test Yaratish',
              isLoading: _isGenerating,
              icon: Icons.flash_on,
              onPressed: _generateQuiz,
            ),
            const SizedBox(height: 28),

            // Preview Section
            if (_generatedQuiz != null) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _generatedQuiz!.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Chip(
                    label: Text('${_generatedQuiz!.questions.length} savol'),
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              Column(
                children: _generatedQuiz!.questions.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final q = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${idx + 1}. ${q.questionText}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 8),
                          ...q.options.asMap().entries.map((optEntry) {
                            final isCorrect = optEntry.key == q.correctOptionIndex;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2.0),
                              child: Row(
                                children: [
                                  Icon(
                                    isCorrect ? Icons.check_circle : Icons.circle_outlined,
                                    size: 16,
                                    color: isCorrect ? AppColors.success : Colors.grey,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    optEntry.value,
                                    style: TextStyle(
                                      color: isCorrect ? AppColors.success : null,
                                      fontWeight: isCorrect ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              CustomButton(
                text: 'Saqlash va Testni Boshlash 🚀',
                backgroundColor: AppColors.success,
                onPressed: _saveAndStartQuiz,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
