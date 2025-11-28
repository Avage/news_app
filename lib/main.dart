import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'data/datasources/news_remote_data_source.dart';
import 'data/repositories/news_repository_impl.dart';
import 'domain/usecases/get_top_headlines.dart';
import 'presentation/pages/news_page.dart';
import 'presentation/viewmodels/news_view_model.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => http.Client()),
        ProxyProvider<http.Client, NewsRemoteDataSource>(
          update: (_, client, __) => NewsRemoteDataSourceImpl(client: client),
        ),
        ProxyProvider<NewsRemoteDataSource, NewsRepositoryImpl>(
          update: (_, dataSource, __) =>
              NewsRepositoryImpl(remoteDataSource: dataSource),
        ),
        ProxyProvider<NewsRepositoryImpl, GetTopHeadlines>(
          update: (_, repository, __) => GetTopHeadlines(repository),
        ),
        ChangeNotifierProxyProvider<GetTopHeadlines, NewsViewModel>(
          create: (context) => NewsViewModel(
            getTopHeadlinesUseCase: Provider.of<GetTopHeadlines>(
              context,
              listen: false,
            ),
          ),
          update: (_, useCase, viewModel) {
            viewModel!.getTopHeadlinesUseCase = useCase;
            return viewModel;
          },
        ),
      ],
      child: MaterialApp(
        title: 'News App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const NewsPage(),
      ),
    );
  }
}
