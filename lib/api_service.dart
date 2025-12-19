import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article_model.dart';

class ApiService {
  static const _apiKey = 'pub_9caccccd4d9d4bcc8bd880dfbaef7d17';

  static const _baseUrl =
      'https://newsdata.io/api/1/news?country=id&apikey=$_apiKey';

  Future<List<Article>> fetchArticles() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = jsonDecode(response.body);

        final List<dynamic> articlesJson = json['results'];

        return articlesJson.map((item) {
          return Article(
            title: item['title'] ?? 'Tanpa Judul',
            description: item['description'],
            urlToImage: item['image_url'],
          );
        }).toList();
      } else {
        throw Exception('Failed to load articles');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server: $e');
    }
  }
}
