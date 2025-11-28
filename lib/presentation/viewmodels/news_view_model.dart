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

  String? _selectedCategory;
  String? _searchQuery;

  String? get selectedCategory => _selectedCategory;

  String? get searchQuery => _searchQuery;

  Future<void> fetchNews({String? category, String? query}) async {
    _status = NewsStatus.loading;
    notifyListeners();

    _selectedCategory = category;
    _searchQuery = query;

    final result = await getTopHeadlinesUseCase(
      GetTopHeadlinesParams(category: category, query: query),
    );

    if (_isDisposed) return;

    final failure = result.$1;
    final articles = result.$2;

    if (failure != null) {
      if (query != null && _articles.isNotEmpty) {
        _articles = _articles
            .where(
              (article) =>
                  article.title.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
        _status = NewsStatus.loaded;
      } else {
        _status = NewsStatus.error;
        _errorMessage = failure.message;
      }
    } else if (articles != null) {
      _status = NewsStatus.loaded;
      _articles = articles;
    }

    if (!_isDisposed) {
      notifyListeners();
    }
  }

  void filterByCategory(String category) {
    fetchNews(category: category);
  }

  void searchNews(String query) {
    if (query.isEmpty) {
      fetchNews(category: _selectedCategory);
    } else {
      fetchNews(category: _selectedCategory, query: query);
    }
  }
}
