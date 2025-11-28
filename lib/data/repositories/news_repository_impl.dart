import '../../core/error/failures.dart';
import '../../domain/entities/article.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_data_source.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<(Failure?, List<Article>?)> getTopHeadlines({
    String? category,
    String? query,
  }) async {
    try {
      final remoteArticles = await remoteDataSource.getTopHeadlines(
        category: category,
        query: query,
      );
      return (null, remoteArticles);
    } on ServerFailure catch (e) {
      return (e, null);
    } catch (e) {
      return (const ConnectionFailure('Failed to connect to the server'), null);
    }
  }
}
