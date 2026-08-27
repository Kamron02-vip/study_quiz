import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/localization_helper.dart';
import '../../../core/widgets/comments_section_widget.dart';
import '../../providers/locale_provider.dart';

class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(LocalizationHelper.of(context, 'comments_section')),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: CommentsSectionWidget(),
      ),
    );
  }
}
