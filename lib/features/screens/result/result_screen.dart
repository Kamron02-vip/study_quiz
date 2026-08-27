import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/comments_provider.dart';
import '../../providers/locale_provider.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final TextEditingController _reviewController = TextEditingController();
  late ConfettiController _confettiController;
  int _selectedRating = 5;
  bool _reviewSubmitted = false;
  bool _hasPlayedConfetti = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 5));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  void _submitReview(String quizTitle) {
    final text = _reviewController.text.trim();
    if (text.isEmpty) return;

    final authProvider = context.read<AuthProvider>();
    final userName = authProvider.currentUser?.name ?? 'Foydalanuvchi';
    final fullCommentText = '[$quizTitle] $text';

    context.read<CommentsProvider>().addComment(
      context,
      userName,
      fullCommentText,
      rating: _selectedRating,
    );

    setState(() {
      _reviewSubmitted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = context.watch<QuizProvider>();
    context.watch<LocaleProvider>();
    final result = quizProvider.lastResult;

    if (result == null) {
      return Scaffold(
        appBar: AppBar(title: Text(LocalizationHelper.of(context, 'quiz'))),
        body: Center(child: Text(LocalizationHelper.of(context, 'result_not_found'))),
      );
    }

    final isSuccess = result.percentage >= 60;
    final wrongAnswers = result.totalQuestions - result.correctAnswers;

    if (isSuccess && !_hasPlayedConfetti) {
      _hasPlayedConfetti = true;
      _confettiController.play();
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, routeResult) {
        if (didPop) return;
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainNav, (route) => false);
      },
      child: Stack(
        children: [
          Scaffold(
            body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isSuccess ? AppColors.success.withValues(alpha: 0.15) : AppColors.error.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isSuccess ? Icons.emoji_events_rounded : Icons.mood_bad_rounded,
                    size: 80,
                    color: isSuccess ? AppColors.success : AppColors.error,
                  ),
                ),
                const SizedBox(height: 24),

                Text(
                  isSuccess
                      ? '🎉 ${LocalizationHelper.of(context, 'quiz_success')}'
                      : LocalizationHelper.of(context, 'quiz_fail'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  result.quizTitle,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                ),
                const SizedBox(height: 32),

                // Score Stat Cards
                Row(
                  children: [
                    Expanded(
                      child: CustomCard(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              '${result.percentage.toInt()}%',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: isSuccess ? AppColors.success : AppColors.error,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(LocalizationHelper.of(context, 'percentage'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CustomCard(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              '+${result.score}',
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(LocalizationHelper.of(context, 'score'), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                CustomCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.check_circle, color: AppColors.success, size: 20),
                              const SizedBox(width: 8),
                              Text('${LocalizationHelper.of(context, 'correct_answers')}:'),
                            ],
                          ),
                          Text(
                            '${result.correctAnswers} / ${result.totalQuestions}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.cancel, color: AppColors.error, size: 20),
                              const SizedBox(width: 8),
                              Text('${LocalizationHelper.of(context, 'wrong_answers')}:'),
                            ],
                          ),
                          Text(
                            '$wrongAnswers / ${result.totalQuestions}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Mandatory Post-Quiz Review Card (Izoh va 1-5 Yulduzli Baholash)
                CustomCard(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: AppColors.primary.withValues(alpha: 0.06),
                  child: _reviewSubmitted
                       ? Row(
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                             const Icon(Icons.check_circle, color: AppColors.success),
                             const SizedBox(width: 8),
                             Text(
                               LocalizationHelper.of(context, 'review_saved'),
                               style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.success),
                             ),
                           ],
                         )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                               children: [
                                 const Icon(Icons.rate_review, color: AppColors.primary, size: 20),
                                 const SizedBox(width: 8),
                                 Expanded(
                                   child: Text(
                                     '⭐ ${LocalizationHelper.of(context, 'leave_review')}',
                                     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                   ),
                                 ),
                               ],
                             ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(5, (index) {
                                final starVal = index + 1;
                                return IconButton(
                                  icon: Icon(
                                    starVal <= _selectedRating ? Icons.star_rounded : Icons.star_border_rounded,
                                    color: Colors.amber,
                                    size: 32,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _selectedRating = starVal;
                                    });
                                  },
                                );
                              }),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _reviewController,
                              maxLines: 2,
                              decoration: InputDecoration(
                                hintText: LocalizationHelper.of(context, 'review_hint'),
                                filled: true,
                                fillColor: Theme.of(context).cardColor,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                icon: const Icon(Icons.send_rounded, size: 18),
                                label: Text(LocalizationHelper.of(context, 'save_review')),
                                onPressed: () => _submitReview(result.quizTitle),
                              ),
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 28),

                // Retry and Home Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          if (quizProvider.currentQuiz != null) {
                            quizProvider.startQuiz(quizProvider.currentQuiz!);
                            Navigator.pushReplacementNamed(context, AppRoutes.quiz);
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 52),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(LocalizationHelper.of(context, 'retry')),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CustomButton(
                        text: LocalizationHelper.of(context, 'back_home'),
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainNav, (route) => false);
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
          // Confetti Overlay
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.green, Colors.blue, Colors.pink, Colors.orange, Colors.purple],
              createParticlePath: drawStar,
            ),
          ),
        ],
      ),
    );
  }

  Path drawStar(Size size) {
    // Method to convert degree to radians
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;
    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * cos(step),
          halfWidth + externalRadius * sin(step));
      path.lineTo(halfWidth + internalRadius * cos(step + halfDegreesPerStep),
          halfWidth + internalRadius * sin(step + halfDegreesPerStep));
    }
    path.close();
    return path;
  }
}
