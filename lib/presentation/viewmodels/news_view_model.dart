import 'package:flutter/foundation.dart';
import '../../domain/entities/article.dart';
import '../../domain/usecases/get_top_headlines.dart';

enum NewsStatus { initial, loading, loaded, error }

class NewsViewModel extends ChangeNotifier {
  GetTopHeadlines getTopHeadlinesUseCase;

  NewsViewModel({required this.getTopHeadlinesUseCase});

  NewsStatus _status = NewsStatus.initial;
  List<Article> _articles = [];
  String? _errorMessage;

  NewsStatus get status => _status;
  List<Article> get articles => _articles;
  String? get errorMessage => _errorMessage;

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> fetchNews() async {
    _status = NewsStatus.loading;
    notifyListeners();

    final result = await getTopHeadlinesUseCase(null);

    if (_isDisposed) return;

    final failure = result.$1;
    final articles = result.$2;

    if (failure != null) {
      _status = NewsStatus.error;
      _errorMessage = failure.message;
    } else if (articles != null) {
      _status = NewsStatus.loaded;
      _articles = articles;
    }

    if (!_isDisposed) {
      notifyListeners();
    }
  }
}
