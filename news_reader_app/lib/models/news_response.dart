import 'article.dart';

class NewsResponse {
  final String status;
  final int totalResults;
  final List<Article> articles;

  NewsResponse({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    final articlesList = json['articles'] as List<dynamic>? ?? [];
    return NewsResponse(
      status: json['status'] as String,
      totalResults: json['totalResults'] as int? ?? 0,
      articles: articlesList.map((article) => Article.fromJson(article as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'totalResults': totalResults,
      'articles': articles.map((article) => article.toJson()).toList(),
    };
  }
}

