import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizProvider = context.watch<QuizProvider>();
    final authProvider = context.watch<AuthProvider>();
    context.watch<LocaleProvider>();

    final quiz = quizProvider.currentQuiz;
    if (quiz == null) {
      return Scaffold(
        appBar: AppBar(title: Text(LocalizationHelper.of(context, 'quiz'))),
        body: const Center(child: Text('Test topilmadi')),
      );
    }

    final currentQuestion = quizProvider.currentQuestion;
    final totalQuestions = quiz.questions.length;
    final currentIndex = quizProvider.currentQuestionIndex;
    final progress = (currentIndex + 1) / totalQuestions;

    final minutes = (quizProvider.secondsRemaining / 60).floor();
    final seconds = quizProvider.secondsRemaining % 60;
    final timerString = '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final confirm = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(LocalizationHelper.of(context, 'leave_quiz_title')),
            content: Text(LocalizationHelper.of(context, 'leave_quiz_desc')),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context, false), child: Text(LocalizationHelper.of(context, 'no'))),
              TextButton(onPressed: () => Navigator.pop(context, true), child: Text(LocalizationHelper.of(context, 'yes'))),
            ],
          ),
        );
        if (confirm == true && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(quiz.title),
          actions: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, size: 18, color: AppColors.primary),
                  const SizedBox(width: 6),
                  Text(
                    timerString,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Question Progress Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${LocalizationHelper.of(context, 'question')} ${currentIndex + 1} / $totalQuestions',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: const TextStyle(fontSize: 14, color: AppColors.primary, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  borderRadius: BorderRadius.circular(10),
                ),
                const SizedBox(height: 24),

                // Question Card & Options List
                if (currentQuestion != null) ...[
                  CustomCard(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      currentQuestion.questionText,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, height: 1.4),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Expanded(
                    child: ListView.builder(
                      itemCount: currentQuestion.options.length,
                      itemBuilder: (context, optionIndex) {
                        final isSelected = quizProvider.selectedAnswers[currentIndex] == optionIndex;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: CustomCard(
                            onTap: () {
                              quizProvider.selectAnswer(currentIndex, optionIndex);
                            },
                            backgroundColor: isSelected
                                ? AppColors.primary.withValues(alpha: 0.12)
                                : Theme.of(context).cardColor,
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected ? AppColors.primary : Colors.grey.withValues(alpha: 0.2),
                                  ),
                                  child: Center(
                                    child: isSelected
                                        ? const Icon(Icons.check, size: 18, color: Colors.white)
                                        : Text(
                                            String.fromCharCode(65 + optionIndex),
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    currentQuestion.options[optionIndex],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],

                // Navigation Controls (Prev / Next / Finish)
                Row(
                  children: [
                    if (currentIndex > 0)
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            quizProvider.previousQuestion();
                          },
                          child: const Icon(Icons.arrow_back),
                        ),
                      ),
                    if (currentIndex > 0) const SizedBox(width: 16),
                    Expanded(
                      child: currentIndex == totalQuestions - 1
                          ? CustomButton(
                              text: LocalizationHelper.of(context, 'submit_quiz'),
                              backgroundColor: AppColors.success,
                              onPressed: () async {
                                final userId = authProvider.currentUser?.uid ?? 'guest';
                                await quizProvider.completeQuiz(userId: userId);
                                if (!context.mounted) return;
                                Navigator.pushReplacementNamed(context, AppRoutes.result);
                              },
                            )
                          : CustomButton(
                              text: LocalizationHelper.of(context, 'next'),
                              onPressed: () {
                                quizProvider.nextQuestion();
                              },
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
