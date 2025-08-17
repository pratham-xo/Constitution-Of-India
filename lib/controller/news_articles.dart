import 'dart:convert';

import 'package:constitution_of_india/model/news_articles.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class NewsArticlesController extends GetxController {
  var articlesList = <NewsArticles>[].obs;
  final dio = Dio();

  @override
  void onInit() {
    fetchArticles();
    // TODO: implement onInit
    super.onInit();
  }

  void fetchArticles() async {
    final url =
        'https://mapi.trycatchtech.com/v3/constitution_of_india/constitution_of_india_news_article';
    var response = await dio.get(url);
    try {
      if (response.data != null) {
        articlesList.value = NewsArticles.getArticles(
          jsonDecode(response.data),
        );
      }
    } catch (e) {
      throw Exception('Failed to load error:$e');
    }
  }
}
