import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_app/models/article.dart';
import 'package:jc_app/widgets/article_card.dart';

class ArticlesPage extends StatelessWidget {
  const ArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Articles')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
        itemCount: sampleArticles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final article = sampleArticles[index];

          return GestureDetector(
            onTap: () =>
                context.push('/articles/${article.id}', extra: article),
            child: ArticleCard(
              article: article,
              width: double.infinity,
              height: 220,
            ),
          );
        },
      ),
    );
  }
}
