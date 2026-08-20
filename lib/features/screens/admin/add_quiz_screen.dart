import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/services/notification_service.dart';
import '../../providers/admin_provider.dart';
import '../../models/quiz_model.dart';
import '../../models/question_model.dart';

class AddQuizScreen extends StatefulWidget {
  const AddQuizScreen({super.key});

  @override
  State<AddQuizScreen> createState() => _AddQuizScreenState();
}

class _AddQuizScreenState extends State<AddQuizScreen> {
  final _titleController = TextEditingController();
  final _timerController = TextEditingController(text: '15');
  final _qTextController = TextEditingController();
  final _opAController = TextEditingController();
  final _opBController = TextEditingController();
  final _opCController = TextEditingController();
  final _opDController = TextEditingController();
  int _correctIndex = 0;

  @override
  void dispose() {
    _titleController.dispose();
    _timerController.dispose();
    _qTextController.dispose();
    _opAController.dispose();
    _opBController.dispose();
    _opCController.dispose();
    _opDController.dispose();
    super.dispose();
  }

  Future<void> _saveQuiz() async {
    if (_titleController.text.trim().isEmpty || _qTextController.text.trim().isEmpty) {
      NotificationService.showMessage(context, "Barcha maydonlarni to'ldiring", isError: true);
      return;
    }

    final newQuestion = QuestionModel(
      id: 'q_${DateTime.now().millisecondsSinceEpoch}',
      questionText: _qTextController.text.trim(),
      options: [
        _opAController.text.trim(),
        _opBController.text.trim(),
        _opCController.text.trim(),
        _opDController.text.trim(),
      ],
      correctOptionIndex: _correctIndex,
    );

    final newQuiz = QuizModel(
      quizId: 'quiz_${DateTime.now().millisecondsSinceEpoch}',
      categoryId: 'math',
      title: _titleController.text.trim(),
      timerMinutes: int.tryParse(_timerController.text) ?? 15,
      questions: [newQuestion],
    );

    final adminProvider = context.read<AdminProvider>();
    final success = await adminProvider.addQuiz(newQuiz);

    if (!mounted) return;

    if (success) {
      NotificationService.showMessage(context, "Yangi test va savol qo'shildi!");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = context.watch<AdminProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Test Qo\'shish')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              controller: _titleController,
              label: 'Test Nomi',
              hint: 'Masalan: Kvadrat Tenglamalar',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _timerController,
              label: 'Vaqt (Daqiqada)',
              hint: '15',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            const Text(
              'Savol ma\'lumotlari',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _qTextController,
              label: 'Savol matni',
              hint: '2 + 2 = ?',
            ),
            const SizedBox(height: 16),
            CustomTextField(controller: _opAController, label: 'Variant A', hint: '3'),
            const SizedBox(height: 10),
            CustomTextField(controller: _opBController, label: 'Variant B', hint: '4'),
            const SizedBox(height: 10),
            CustomTextField(controller: _opCController, label: 'Variant C', hint: '5'),
            const SizedBox(height: 10),
            CustomTextField(controller: _opDController, label: 'Variant D', hint: '6'),
            const SizedBox(height: 16),
            const Text('To\'g\'ri variant:', style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButton<int>(
              value: _correctIndex,
              isExpanded: true,
              items: const [
                DropdownMenuItem(value: 0, child: Text('Variant A')),
                DropdownMenuItem(value: 1, child: Text('Variant B')),
                DropdownMenuItem(value: 2, child: Text('Variant C')),
                DropdownMenuItem(value: 3, child: Text('Variant D')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _correctIndex = val);
              },
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Testni Saqlash',
              isLoading: adminProvider.isLoading,
              onPressed: _saveQuiz,
            ),
          ],
        ),
      ),
    );
  }
}
