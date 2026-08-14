class Article {
  final int userId;
  final int id;
  final String title;
  final String body;
  final String category;
  final String imageUrl;

  const Article({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.imageUrl,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      userId: int.tryParse(json['userId'].toString()) ?? 0,
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      category: '',
      imageUrl: '',
    );
  }
}