import 'package:flutter/material.dart';
import 'package:news_app/models/news_model.dart';
import 'package:http/http.dart' as http;

final _URL_NEWS = "https://newsapi.org/v2";
final _APIKEY = "6fb2ceb0c36e4380af757e4b00ec0193";


class NewsService with ChangeNotifier {
  List<Article> headlines = [];
  Map<String, List<Article>> categoryHeadlines = {};
  bool isLoadingCategory = false;

  NewsService() {
    getTopHeadlines();
  }

  Future<void> getTopHeadlines() async {
    final url = Uri.parse(
      '$_URL_NEWS/top-headlines?country=us&apiKey=$_APIKEY',
    );

    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final newResponse = reqResListadoFromJson(resp.body);
        headlines.addAll(newResponse.articles);
        notifyListeners();
      } else {
        debugPrint('Error al cargar las noticias ${resp.statusCode}');
      }
    } catch (e) {
      debugPrint('Excepcion al cargar noticias: $e');
    }
  }

  Future<void> getHeadlinesByCategory(String category) async {
    isLoadingCategory = true;
    notifyListeners();

    final url = Uri.parse(
      '$_URL_NEWS/top-headlines?country=us&category=$category&apiKey=$_APIKEY',
    );

    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final newResponse = reqResListadoFromJson(resp.body);
        categoryHeadlines[category] = newResponse.articles;
      } else {
        debugPrint('Error al cargar categoría $category: ${resp.statusCode}');
      }
    } catch (e) {
      debugPrint('Excepción al cargar categoría: $e');
    } finally {
      isLoadingCategory = false;
      notifyListeners();
    }
  }
}
