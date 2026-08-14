import 'package:flutter/material.dart';

import '../data/gaming_articles.dart';
import '../models/article_model.dart';
import '../services/article_service.dart';
import 'article_detail_screen.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final Future<List<Article>> _futureArticles;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _futureArticles = _getAllArticles();

    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
      });
    });
  }

  Future<List<Article>> _getAllArticles() async {
    final response = await ArticleService().getAllArticle();

    return response.take(7).map((item) {
      final apiArticle = Article.fromJson(item as Map<String, dynamic>);
      final gamingContent = gamingContentForId(apiArticle.id);

      return Article(
        userId: apiArticle.userId,
        id: apiArticle.id,
        title: gamingContent.title,
        body: gamingContent.body,
        category: gamingContent.category,
        imageUrl: gamingContent.imageUrl,
      );
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Article>>(
      future: _futureArticles,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(
            child: Text('Unable to load articles. Check your internet connection.'),
          );
        }

        final articles = (snapshot.data ?? []).where((article) {
          final text = '${article.title} ${article.body}'.toLowerCase();
          return text.contains(_query.toLowerCase());
        }).toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search gaming stories',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: _searchController.clear,
                        ),
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            Expanded(
              child: articles.isEmpty
                  ? const Center(child: Text('No matching stories found.'))
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                      itemCount: articles.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final article = articles[index];

                        return Card(
                          clipBehavior: Clip.antiAlias,
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                article.imageUrl,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => const SizedBox(
                                  width: 70,
                                  height: 70,
                                  child: Icon(Icons.image_not_supported),
                                ),
                              ),
                            ),
                            title: Text(
                              article.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                article.body,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ArticleDetailScreen(article: article),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}