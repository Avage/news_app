import '../../domain/entities/article.dart';

class ArticleModel extends Article {
  const ArticleModel({required super.title, super.imageUrl});

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? 'No Title',
      imageUrl: json['urlToImage'],
    );
  }
}
