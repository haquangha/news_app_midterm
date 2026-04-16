import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  List<News> _allNews = [];
  List<News> _displayNews = [];
  bool _isLoading = false;
  String _errorMessage = ""; // Lưu tin nhắn lỗi

  List<News> get items => _displayNews;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage; // Getter để UI lấy lỗi

  // Lấy danh sách yêu thích
  List<News> get favoriteItems => _allNews.where((news) => news.isFavorite).toList();

  final ApiService _apiService = ApiService();

  Future<void> loadNews() async {
    _isLoading = true;
    _errorMessage = ""; // Xóa lỗi cũ trước khi tải lại
    notifyListeners();

    try {
      _allNews = await _apiService.fetchNews();
      _displayNews = _allNews;
    } catch (e) {
      // Gán thông báo khi mất mạng hoặc lỗi server
      _errorMessage = "Không có kết nối mạng. Vui lòng kiểm tra lại!";
    }

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (query.isEmpty) {
      _displayNews = _allNews;
    } else {
      _displayNews = _allNews
          .where((news) => news.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(News news) {
    final index = _allNews.indexWhere((element) => element.id == news.id);
    if (index != -1) {
      _allNews[index].isFavorite = !_allNews[index].isFavorite;
      notifyListeners();
    }
  }
}