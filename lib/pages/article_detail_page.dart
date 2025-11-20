import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:jc_app/models/article.dart';
import 'package:jc_app/theme/app_theme.dart';

class ArticleDetailPage extends StatelessWidget {
  final Article article;

  const ArticleDetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = theme.textTheme.bodyLarge?.copyWith(height: 1.6);

    return Scaffold(
      backgroundColor: AppTheme.offWhite,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppTheme.primaryBlack,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                article.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    article.coverImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppTheme.lightGrey,
                        child: const Icon(
                          Icons.image_not_supported,
                          color: AppTheme.lighterGrey,
                          size: 64,
                        ),
                      );
                    },
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Colors.black54],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(article.title, style: theme.textTheme.headlineMedium),
                if (article.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    article.description!,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppTheme.lighterGrey,
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                MarkdownBody(
                  data: article.content,
                  selectable: true,
                  styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
                    p: bodyStyle,
                    h1: theme.textTheme.displaySmall,
                    h2: theme.textTheme.headlineMedium,
                    h3: theme.textTheme.titleLarge,
                    blockquoteDecoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: AppTheme.primaryBlack.withOpacity(0.2),
                          width: 4,
                        ),
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
