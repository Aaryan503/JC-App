import 'package:flutter/material.dart';
import 'package:jc_app/models/article.dart';
import 'package:jc_app/theme/app_theme.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final double? width;
  final double? height;

  const ArticleCard({
    super.key,
    required this.article,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 280,
      height: height ?? 200,
      margin: const EdgeInsets.only(right: 12),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              article.coverImageUrl,
              width: double.infinity,
              height: (height ?? 200) * 0.6,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: (height ?? 200) * 0.6,
                  color: AppTheme.lightGrey,
                  child: const Icon(
                    Icons.image_not_supported,
                    color: AppTheme.lighterGrey,
                    size: 40,
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                article.title,
                style: AppTheme.cardTitleStyle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

