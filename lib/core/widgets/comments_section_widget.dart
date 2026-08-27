import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/config/app_colors.dart';
import '../../features/providers/comments_provider.dart';
import '../../features/providers/auth_provider.dart';
import '../../features/providers/locale_provider.dart';
import '../utils/localization_helper.dart';
import 'custom_card.dart';
import 'custom_button.dart';

class CommentsSectionWidget extends StatefulWidget {
  const CommentsSectionWidget({super.key});

  @override
  State<CommentsSectionWidget> createState() => _CommentsSectionWidgetState();
}

class _CommentsSectionWidgetState extends State<CommentsSectionWidget> {
  final _commentController = TextEditingController();
  int _selectedRating = 5;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    final authProvider = context.read<AuthProvider>();
    final userName = authProvider.currentUser?.name ?? 'Foydalanuvchi';

    context.read<CommentsProvider>().addComment(context, userName, text, rating: _selectedRating);
    _commentController.clear();
    setState(() {
      _selectedRating = 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    context.watch<LocaleProvider>();
    final commentsProvider = context.watch<CommentsProvider>();
    final comments = commentsProvider.comments;
    final currentUserName = context.watch<AuthProvider>().currentUser?.name ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.comment_rounded, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  LocalizationHelper.of(context, 'comments_section'),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(
                  commentsProvider.averageRating.toStringAsFixed(1),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Add Comment Input Box with Star Rating Selector
        CustomCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Rating Bar
              Row(
                children: [
                  Text(
                    '${LocalizationHelper.of(context, 'rating')}: ',
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                  Row(
                    children: List.generate(5, (index) {
                      final starVal = index + 1;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedRating = starVal;
                          });
                        },
                        child: Icon(
                          starVal <= _selectedRating ? Icons.star_rounded : Icons.star_border_rounded,
                          color: Colors.amber,
                          size: 24,
                        ),
                      );
                    }),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _commentController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: LocalizationHelper.of(context, 'write_comment'),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: 140,
                  child: CustomButton(
                    text: LocalizationHelper.of(context, 'submit_comment'),
                    icon: Icons.send,
                    onPressed: _submitComment,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Comments List Output Below
        if (comments.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(LocalizationHelper.of(context, 'no_comments_yet')),
          )
        else
          Column(
            children: comments.map((c) {
              final formattedDate = '${c.date.day.toString().padLeft(2, '0')}.${c.date.month.toString().padLeft(2, '0')}.${c.date.year}';
              final isOwnComment = c.userName == currentUserName || c.userName == 'Asilbek';

              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: CustomCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                        child: Text(
                          c.userName.isNotEmpty ? c.userName.substring(0, 1).toUpperCase() : 'U',
                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      c.userName,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: List.generate(
                                        5,
                                        (i) => Icon(
                                          i < c.rating ? Icons.star_rounded : Icons.star_border_rounded,
                                          color: Colors.amber,
                                          size: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      formattedDate,
                                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                                    ),
                                    if (isOwnComment) ...[
                                      PopupMenuButton<String>(
                                        icon: const Icon(Icons.more_vert, size: 16, color: Colors.grey),
                                        onSelected: (val) {
                                          if (val == 'delete') {
                                            commentsProvider.deleteComment(c.id);
                                          }
                                        },
                                        itemBuilder: (ctx) => [
                                          PopupMenuItem(
                                            value: 'delete',
                                            child: Text(LocalizationHelper.of(context, 'delete_comment')),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              c.text,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}
