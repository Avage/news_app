import 'package:flutter_dotenv/flutter_dotenv.dart';

class Constants {
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
  static const String baseUrl = 'https://newsapi.org/v2';
  static const String topHeadlinesEndpoint = '/top-headlines';
}
