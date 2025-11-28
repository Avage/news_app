import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class GetTopHeadlinesParams {
  final String? category;
  final String? query;

  const GetTopHeadlinesParams({this.category, this.query});
}

class GetTopHeadlines
    implements UseCase<(Failure?, List<Article>?), GetTopHeadlinesParams?> {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  @override
  Future<(Failure?, List<Article>?)> call(GetTopHeadlinesParams? params) async {
    return await repository.getTopHeadlines(
      category: params?.category,
      query: params?.query,
    );
  }
}
