

import 'package:curso_fh/17_provider_app_noticias/models/category_models.dart';
import 'package:curso_fh/17_provider_app_noticias/models/news_models.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:http/http.dart' as http;

final _url_news = 'https://newsapi.org/v2';
final _apiKey = 'a20dfab0ac774100a36ef2616452613b';

class NewsServices with ChangeNotifier {

  List<Article> headlines = [];
  String _selectedCategory = 'business';

  List<Category> categories = [
    Category(icon: FontAwesomeIcons.building, name: 'business'),
    Category(icon: FontAwesomeIcons.tv, name: 'entertainment'),
    Category(icon: FontAwesomeIcons.headSideVirus, name: 'health'),
    Category(icon: FontAwesomeIcons.vials, name: 'science'),
    Category(icon: FontAwesomeIcons.volleyball, name: 'sports'),
    Category(icon: FontAwesomeIcons.memory, name: 'technology'),
  ];

  Map<String , List<Article>> categoryArticles = {};

  NewsServices(){
    getTopHeadLines();
    for (var item in categories) {
  categoryArticles[item.name] = [];
}
  }

  get selectedCategory => _selectedCategory;

  set selectedCategory(String value) {
    _selectedCategory = value;
    getArticlesByCategory(value);
    notifyListeners();
  }

  List<Article>? get getArticlesCategoriaSeleccionada => categoryArticles[selectedCategory];

  getTopHeadLines() async{
    final url = Uri.parse('$_url_news/top-headlines?country=us&apiKey=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final NewsResponse newsResponse = newsResponseFromJson(response.body);
      headlines.addAll(newsResponse.articles);
      notifyListeners();
    } else {
      // Handle error, e.g., print error or show message
      print('Error fetching news: ${response.statusCode}');
    }
  }

  getArticlesByCategory (String category) async{

    if (categoryArticles[category]!.isNotEmpty) {
      return categoryArticles[category];
    }

    final url = Uri.parse('$_url_news/top-headlines?country=us&apiKey=$_apiKey&category=$category');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final NewsResponse newsResponse = newsResponseFromJson(response.body);
      headlines.addAll(newsResponse.articles);

      categoryArticles[category]?.addAll(newsResponse.articles);

      notifyListeners();
    } else {
      // Handle error, e.g., print error or show message
      print('Error fetching news: ${response.statusCode}');
    }
  }
}