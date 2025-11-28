import 'package:equatable/equatable.dart';

class Article extends Equatable {
  final String title;
  final String? imageUrl;

  const Article({required this.title, this.imageUrl});

  @override
  List<Object?> get props => [title, imageUrl];
}
