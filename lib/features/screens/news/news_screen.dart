import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../app/config/app_colors.dart';
import '../../../app/config/app_routes.dart';
import '../../../core/services/firebase_service.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/custom_card.dart';
import '../../models/news_model.dart';
import '../../providers/locale_provider.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseService = context.watch<FirebaseService>();
    context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(LocalizationHelper.of(context, 'news_and_blogs'))),
      body: FutureBuilder<List<NewsModel>>(
        future: firebaseService.getNews(),
        builder: (context, snapshot) {
          final news = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: news.length,
            itemBuilder: (context, index) {
              final item = news[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: CustomCard(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.newsDetail, arguments: item);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.newspaper, color: AppColors.primary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item.title,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.date,
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
