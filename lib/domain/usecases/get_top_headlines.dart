import '../../core/error/failures.dart';
import '../../core/usecases/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class GetTopHeadlines implements UseCase<(Failure?, List<Article>?), void> {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  @override
  Future<(Failure?, List<Article>?)> call(void params) async {
    return await repository.getTopHeadlines();
  }
}
