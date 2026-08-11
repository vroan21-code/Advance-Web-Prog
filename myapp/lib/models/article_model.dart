class Article {
  final int userId;
  final int id;
  final String title;
  final String body;
  final String category;

  const Article({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    this.category = 'Marvel Universe',
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      userId: json['userId'] as int? ?? 0,
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? 'Untitled story',
      body: json['body'] as String? ?? '',
      category: json['category'] as String? ?? 'Marvel Universe',
    );
  }
}
