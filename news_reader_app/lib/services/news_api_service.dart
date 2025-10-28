import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_response.dart';
import '../models/article.dart';

class NewsApiService {
  // Đây là API key miễn phí từ NewsAPI.org
  // Bạn có thể đăng ký lấy API key miễn phí tại: https://newsapi.org/
  // API key miễn phí có giới hạn: 100 requests/day
  static const String baseUrl = 'https://newsapi.org';
  
  // ⚠️ QUAN TRỌNG: Thay YOUR_API_KEY bằng API key của bạn
  // Để lấy API key: https://newsapi.org/register
  // Nếu không có API key, ứng dụng sẽ hiển thị lỗi "API key không hợp lệ"
  static const String apiKey = '0bef3ec4e92f4187b63bf13e27116d03'; // TODO: Thay bằng API key thực tế của bạn
  
  // Kiểm tra xem API key có hợp lệ không
  bool get _isApiKeyValid => apiKey != 'YOUR_API_KEY_HERE' && apiKey.isNotEmpty;
  
  // Tạo dữ liệu mẫu khi không có API key hoặc lỗi kết nối
  NewsResponse _getSampleData() {
    final sampleArticles = [
      Article(
        source: Source(id: 'sample-1', name: 'Tin Tức Mẫu'),
        author: 'Tác giả mẫu',
        title: 'Tin tức mẫu 1: Công nghệ Flutter phát triển mạnh',
        description: 'Flutter đang trở thành một trong những framework phổ biến nhất cho phát triển ứng dụng di động.',
        url: 'https://flutter.dev',
        urlToImage: 'https://via.placeholder.com/300x200?text=Flutter+News',
        publishedAt: DateTime.now().toIso8601String(),
        content: 'Nội dung chi tiết của tin tức mẫu về Flutter...',
      ),
      Article(
        source: Source(id: 'sample-2', name: 'Tech News'),
        author: 'Tech Writer',
        title: 'Tin tức mẫu 2: Xu hướng phát triển ứng dụng 2024',
        description: 'Các xu hướng công nghệ mới trong năm 2024 sẽ định hình tương lai của ngành công nghệ.',
        url: 'https://example.com',
        urlToImage: 'https://via.placeholder.com/300x200?text=Tech+Trends',
        publishedAt: DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        content: 'Nội dung chi tiết về xu hướng công nghệ 2024...',
      ),
      Article(
        source: Source(id: 'sample-3', name: 'Mobile News'),
        author: 'Mobile Expert',
        title: 'Tin tức mẫu 3: Cross-platform development với Flutter',
        description: 'Flutter giúp các nhà phát triển tạo ứng dụng đa nền tảng một cách hiệu quả.',
        url: 'https://flutter.dev',
        urlToImage: 'https://via.placeholder.com/300x200?text=Cross+Platform',
        publishedAt: DateTime.now().subtract(const Duration(hours: 4)).toIso8601String(),
        content: 'Chi tiết về phát triển ứng dụng đa nền tảng...',
      ),
    ];
    
    return NewsResponse(
      status: 'ok',
      totalResults: sampleArticles.length,
      articles: sampleArticles,
    );
  }
  
  // Fetch tin tức mới nhất (top headlines)
  Future<NewsResponse> fetchTopHeadlines({
    String country = 'us',
    String category = '',
    String? query,
  }) async {
    // Kiểm tra API key trước khi gọi API
    if (!_isApiKeyValid) {
      print('⚠️ API key chưa được cấu hình. Sử dụng dữ liệu mẫu.');
      return _getSampleData();
    }
    
    final String url;
    
    if (query != null && query.isNotEmpty) {
      // Search everything khi có query
      url = 'https://newsapi.org/v2/everything?q=$query&sortBy=publishedAt&apiKey=$apiKey';
    } else if (category.isNotEmpty) {
      url = '$baseUrl/v2/top-headlines?country=$country&category=$category&apiKey=$apiKey';
    } else {
      url = '$baseUrl/v2/top-headlines?country=$country&apiKey=$apiKey';
    }
    
    try {
      print('🔗 Đang gọi API: $url');
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return NewsResponse.fromJson(data);
      } else if (response.statusCode == 401) {
        print('❌ API key không hợp lệ. Sử dụng dữ liệu mẫu.');
        return _getSampleData();
      } else {
        print('❌ Lỗi API (${response.statusCode}). Sử dụng dữ liệu mẫu.');
        return _getSampleData();
      }
    } catch (e) {
      print('❌ Lỗi kết nối: $e. Sử dụng dữ liệu mẫu.');
      return _getSampleData();
    }
  }
  
  // Fetch tất cả bài viết với từ khóa
  Future<NewsResponse> searchEverything(String query, {String? sortBy}) async {
    // Kiểm tra API key trước khi gọi API
    if (!_isApiKeyValid) {
      print('⚠️ API key chưa được cấu hình. Sử dụng dữ liệu mẫu.');
      return _getSampleData();
    }
    
    final sort = sortBy ?? 'publishedAt';
    final url = 'https://newsapi.org/v2/everything?q=$query&sortBy=$sort&apiKey=$apiKey';
    
    try {
      print('🔍 Đang tìm kiếm: $query');
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return NewsResponse.fromJson(data);
      } else if (response.statusCode == 401) {
        print('❌ API key không hợp lệ. Sử dụng dữ liệu mẫu.');
        return _getSampleData();
      } else {
        print('❌ Lỗi tìm kiếm (${response.statusCode}). Sử dụng dữ liệu mẫu.');
        return _getSampleData();
      }
    } catch (e) {
      print('❌ Lỗi tìm kiếm: $e. Sử dụng dữ liệu mẫu.');
      return _getSampleData();
    }
  }
}

