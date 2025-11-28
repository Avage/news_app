import 'package:equatable/equatable.dart';

class Article extends Equatable {
  final String title;
  final String? imageUrl;
  final String? source;
  final String? author;
  final String? description;

  const Article({
    required this.title,
    this.imageUrl,
    this.source,
    this.author,
    this.description,
  });

  @override
  List<Object?> get props => [title, imageUrl, source, author, description];
}
