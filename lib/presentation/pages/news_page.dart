import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/news_view_model.dart';
import '../widgets/news_item_widget.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Top Headlines')),
      body: Consumer<NewsViewModel>(
        builder: (context, viewModel, child) {
          switch (viewModel.status) {
            case NewsStatus.initial:
              WidgetsBinding.instance.addPostFrameCallback((_) {
                viewModel.fetchNews();
              });
              return const Center(child: CircularProgressIndicator());
            case NewsStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case NewsStatus.error:
              return Center(child: Text('Error: ${viewModel.errorMessage}'));
            case NewsStatus.loaded:
              return ListView.builder(
                itemCount: viewModel.articles.length,
                itemBuilder: (context, index) {
                  final article = viewModel.articles[index];
                  return NewsItemWidget(article: article);
                },
              );
          }
        },
      ),
    );
  }
}
