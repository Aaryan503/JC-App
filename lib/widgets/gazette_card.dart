import 'package:flutter/material.dart';
import 'package:jc_app/models/gazette.dart';
import 'package:jc_app/theme/app_theme.dart';

class GazetteCard extends StatelessWidget {
  final Gazette gazette;
  final double? width;
  final double? height;

  const GazetteCard({
    super.key,
    required this.gazette,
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
              gazette.coverImageUrl,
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
                'Gazette Volume ${gazette.volume}',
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

