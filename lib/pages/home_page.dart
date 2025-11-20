import 'package:flutter/material.dart';
import 'package:jc_app/models/article.dart';
import 'package:jc_app/models/gazette.dart';
import 'package:jc_app/widgets/article_card.dart';
import 'package:jc_app/widgets/gazette_card.dart';
import 'package:jc_app/theme/app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Sample data - replace with actual data source
  final Article featuredArticle = const Article(
    id: '1',
    title: 'The Future of Technology',
    coverImageUrl: 'https://picsum.photos/400/300?random=1',
    description: 'This is a featured article about technology.',
    content: '# The Future of Technology\n\nThis is placeholder content.',
  );

  List<Article> get recentArticles => [
        const Article(
          id: '2',
          title: 'Innovation in AI',
          coverImageUrl: 'https://picsum.photos/400/300?random=2',
          content: '# Innovation in AI\n\nPreview text.',
        ),
        const Article(
          id: '3',
          title: 'Climate Change Solutions',
          coverImageUrl: 'https://picsum.photos/400/300?random=3',
          content: '# Climate Change Solutions\n\nPreview text.',
        ),
        const Article(
          id: '4',
          title: 'Space Exploration',
          coverImageUrl: 'https://picsum.photos/400/300?random=4',
          content: '# Space Exploration\n\nPreview text.',
        ),
        const Article(
          id: '5',
          title: 'Healthcare Advances',
          coverImageUrl: 'https://picsum.photos/400/300?random=5',
          content: '# Healthcare Advances\n\nPreview text.',
        ),
      ];

  List<Gazette> get recentGazettes => [
        const Gazette(
          id: '1',
          volume: '2024-01',
          coverImageUrl: 'https://picsum.photos/400/300?random=10',
        ),
        const Gazette(
          id: '2',
          volume: '2024-02',
          coverImageUrl: 'https://picsum.photos/400/300?random=11',
        ),
        const Gazette(
          id: '3',
          volume: '2024-03',
          coverImageUrl: 'https://picsum.photos/400/300?random=12',
        ),
        const Gazette(
          id: '4',
          volume: '2023-12',
          coverImageUrl: 'https://picsum.photos/400/300?random=13',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JC App'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                height: 300,
                decoration: AppTheme.cardDecoration,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        featuredArticle.coverImageUrl,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            color: AppTheme.lightGrey,
                            child: const Icon(
                              Icons.image_not_supported,
                              color: AppTheme.lighterGrey,
                              size: 50,
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        featuredArticle.title,
                        style: Theme.of(context).textTheme.titleLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Text(
                'Recent Articles',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: recentArticles.length,
                itemBuilder: (context, index) {
                  return ArticleCard(article: recentArticles[index]);
                },
              ),
            ),

            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Text(
                'Recent Gazettes',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: recentGazettes.length,
                itemBuilder: (context, index) {
                  return GazetteCard(gazette: recentGazettes[index]);
                },
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

