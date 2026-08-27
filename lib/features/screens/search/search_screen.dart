import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_card.dart';
import '../../providers/search_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../providers/locale_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearchSubmitted(String query) {
    if (query.trim().isEmpty) return;
    context.read<SearchProvider>().search(context, query);
  }

  @override
  Widget build(BuildContext context) {
    final searchProvider = context.watch<SearchProvider>();
    context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: false,
          textInputAction: TextInputAction.search,
          onSubmitted: _onSearchSubmitted,
          decoration: InputDecoration(
            hintText: LocalizationHelper.of(context, 'search_placeholder'),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            suffixIcon: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => _onSearchSubmitted(_controller.text),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search History Chips
            if (searchProvider.searchHistory.isNotEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocalizationHelper.of(context, 'search'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      searchProvider.clearHistory();
                    },
                    child: const Icon(Icons.clear_all, size: 20),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: searchProvider.searchHistory.map((item) {
                  return ActionChip(
                    label: Text(item),
                    onPressed: () {
                      _controller.text = item;
                      _onSearchSubmitted(item);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
            ],

            // Results Section
            if (searchProvider.query.isNotEmpty) ...[
              Text(
                '${LocalizationHelper.of(context, 'search')}: "${searchProvider.query}"',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Expanded(
                child: searchProvider.quizResults.isEmpty && searchProvider.categoryResults.isEmpty
                    ? Center(child: Text(LocalizationHelper.of(context, 'no_results_found')))
                    : ListView(
                        children: [
                          ...searchProvider.categoryResults.map((cat) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: CustomCard(
                                onTap: () => Navigator.pushNamed(context, AppRoutes.category),
                                child: ListTile(
                                  leading: const Icon(Icons.category, color: AppColors.primary),
                                  title: Text(cat.title),
                                  subtitle: Text(LocalizationHelper.of(context, 'categories')),
                                  trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                                ),
                              ),
                            );
                          }),
                          ...searchProvider.quizResults.map((quiz) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: CustomCard(
                                onTap: () {
                                  context.read<QuizProvider>().startQuiz(quiz);
                                  Navigator.pushNamed(context, AppRoutes.quiz);
                                },
                                child: ListTile(
                                  leading: const Icon(Icons.quiz, color: AppColors.primary),
                                  title: Text(quiz.title),
                                  subtitle: Text('${quiz.timerMinutes} min • ${quiz.questions.length} ${LocalizationHelper.of(context, 'question').toLowerCase()}'),
                                  trailing: const Icon(Icons.play_arrow, color: AppColors.primary),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
