import 'package:flutter/material.dart';

import '../models/article_model.dart';

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.red.shade900,
      Colors.blue.shade900,
      Colors.deepPurple.shade700,
    ];
    final accent = colors[(article.id - 1) % colors.length];

    return Scaffold(
      appBar: AppBar(title: const Text('Article details')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(colors: [accent, Colors.black87]),
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: 18,
                  bottom: 12,
                  child: Icon(
                    Icons.auto_awesome,
                    size: 86,
                    color: Colors.white24,
                  ),
                ),
                Positioned(
                  left: 18,
                  bottom: 18,
                  child: Text(
                    article.category,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            article.title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Article User ${article.userId}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          Text(
            article.body,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}
