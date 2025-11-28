import '../../domain/entities/article.dart';

class ArticleModel extends Article {
  const ArticleModel({
    required super.title,
    super.imageUrl,
    super.source,
    super.author,
    super.description,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? 'No Title',
      imageUrl: json['urlToImage'],
      source: json['source']?['name'],
      author: json['author'],
      description: json['description'],
    );
  }
}
