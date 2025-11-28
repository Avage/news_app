import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/news_view_model.dart';
import '../widgets/news_item_widget.dart';
import 'article_details_page.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NewsViewModel>().fetchNews();
    });
  }

  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Headlines'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: SearchBar(
                    controller: _searchController,
                    hintText: 'Search...',
                    onSubmitted: (query) {
                      context.read<NewsViewModel>().searchNews(query);
                    },
                    trailing: [
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context.read<NewsViewModel>().searchNews('');
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.filter_list),
                  onSelected: (category) {
                    context.read<NewsViewModel>().filterByCategory(category);
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'business',
                      child: Text('Business'),
                    ),
                    const PopupMenuItem(
                      value: 'entertainment',
                      child: Text('Entertainment'),
                    ),
                    const PopupMenuItem(
                      value: 'general',
                      child: Text('General'),
                    ),
                    const PopupMenuItem(value: 'health', child: Text('Health')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Consumer<NewsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.status == NewsStatus.initial) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              viewModel.fetchNews();
            });
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.status == NewsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.status == NewsStatus.error) {
            return Center(child: Text('Error: ${viewModel.errorMessage}'));
          }

          if (viewModel.articles.isEmpty) {
            return const Center(child: Text('No Results Found'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              await viewModel.fetchNews(
                category: viewModel.selectedCategory,
                query: viewModel.searchQuery,
              );
            },
            child: ListView.builder(
              itemCount: viewModel.articles.length,
              itemBuilder: (context, index) {
                final article = viewModel.articles[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ArticleDetailsPage(article: article),
                      ),
                    );
                  },
                  child: NewsItemWidget(article: article),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
