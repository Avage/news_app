import '../../core/error/failures.dart';
import '../entities/article.dart';

abstract class NewsRepository {
  Future<(Failure?, List<Article>?)> getTopHeadlines({
    String? category,
    String? query,
  });
}
